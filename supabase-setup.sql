-- =========================================================
-- 졸업전시 영상 방명록 : Supabase 초기 설정
-- Supabase 대시보드 → SQL Editor → New query 에 전체를 붙여넣고 Run
-- =========================================================

-- 1) 방명록 테이블
create table if not exists public.entries (
  id          uuid primary key default gen_random_uuid(),
  created_at  timestamptz not null default now(),
  name        text check (char_length(name) <= 20),
  transcript  text check (char_length(transcript) <= 400),
  frame       text check (frame in ('polaroid','film','label')),
  poster_path text not null,
  video_path  text not null,
  video_dur   int  check (video_dur between 0 and 120),
  hidden      boolean not null default false   -- 보관(화면에서 숨김)
);
alter table public.entries add column if not exists hidden boolean not null default false;

alter table public.entries enable row level security;

-- 사이트(Data API)가 테이블에 접근할 수 있게 권한 부여
grant usage on schema public to anon, authenticated;
grant select on public.entries to anon, authenticated;
grant insert, delete on public.entries to authenticated;
grant update (hidden) on public.entries to authenticated;

-- 관람객은 보관되지 않은 방명록만, 운영자는 전부 볼 수 있음
drop policy if exists "entries are public" on public.entries;
create policy "entries are public" on public.entries
  for select to anon using (hidden = false);
drop policy if exists "operator can see all" on public.entries;
create policy "operator can see all" on public.entries
  for select to authenticated using (true);

-- 운영자만 보관/보이기 전환 가능
drop policy if exists "operator can archive" on public.entries;
create policy "operator can archive" on public.entries
  for update to authenticated using (true) with check (true);

-- 로그인한 운영자(전시장 아이패드)만 남기기·삭제 가능
drop policy if exists "operator can insert" on public.entries;
create policy "operator can insert" on public.entries
  for insert to authenticated with check (true);

drop policy if exists "operator can delete" on public.entries;
create policy "operator can delete" on public.entries
  for delete to authenticated using (true);

-- 2) 영상·표지 저장소 (공개 버킷, 파일당 최대 25MB)
insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('guestbook', 'guestbook', true, 26214400, array['video/mp4','video/webm','image/jpeg'])
on conflict (id) do update
  set public = excluded.public,
      file_size_limit = excluded.file_size_limit,
      allowed_mime_types = excluded.allowed_mime_types;

drop policy if exists "guestbook files are public" on storage.objects;
create policy "guestbook files are public" on storage.objects
  for select using (bucket_id = 'guestbook');

drop policy if exists "operator can upload guestbook files" on storage.objects;
create policy "operator can upload guestbook files" on storage.objects
  for insert to authenticated with check (bucket_id = 'guestbook');

drop policy if exists "operator can delete guestbook files" on storage.objects;
create policy "operator can delete guestbook files" on storage.objects
  for delete to authenticated using (bucket_id = 'guestbook');
