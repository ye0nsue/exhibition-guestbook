-- =========================================================
-- 업데이트: 보관(숨기기) 기능 추가
-- 이미 supabase-setup.sql 을 실행한 프로젝트에서 이 파일을 한 번만 실행하세요.
-- Supabase 대시보드 → SQL Editor → New query → 전체 붙여넣기 → Run
-- =========================================================

-- 1) 보관 여부 칸 추가 (기본값: 보이기)
alter table public.entries
  add column if not exists hidden boolean not null default false;

-- 2) 관람객(로그인 안 함)은 보관되지 않은 방명록만 볼 수 있음
drop policy if exists "entries are public" on public.entries;
create policy "entries are public" on public.entries
  for select to anon using (hidden = false);

-- 3) 운영자(로그인)는 보관된 것까지 모두 볼 수 있음
drop policy if exists "operator can see all" on public.entries;
create policy "operator can see all" on public.entries
  for select to authenticated using (true);

-- 4) 운영자만 보관/보이기를 바꿀 수 있음 (hidden 칸만 수정 가능)
grant update (hidden) on public.entries to authenticated;
drop policy if exists "operator can archive" on public.entries;
create policy "operator can archive" on public.entries
  for update to authenticated using (true) with check (true);
