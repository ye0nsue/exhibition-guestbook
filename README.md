# 졸업전시 영상 방명록 — 설치 가이드

전시장 아이패드에 라이브 카메라 화면이 떠 있고, 관람객이 녹화 버튼을 누르면 20초 영상(소리 포함)과 실시간 자막이 남는 방명록이에요.
사이트는 Vercel에 배포하고, 영상·표지·자막 저장은 Supabase를 써요.

```
index.html          사이트 본체
config.js           Supabase 주소·키, 화면 문구 설정  ← 여기만 고치면 돼요
supabase-setup.sql  Supabase에 한 번 실행할 설정
```

---

## 1. Supabase 준비 (약 10분)

1. https://supabase.com 에 가입하고 **New project**를 만들어요.
   - Region은 **Northeast Asia (Seoul)**을 고르세요.
   - Database password는 아무거나 정해서 따로 적어 두세요. 사이트에서는 쓰지 않아요.
2. 왼쪽 메뉴 **SQL Editor → New query**를 열고, `supabase-setup.sql` 내용을 통째로 붙여넣은 뒤 **Run**을 누르세요.
   - `Success`가 뜨면 방명록 테이블과 `guestbook` 저장 공간이 만들어진 거예요.
3. **Authentication → Sign In / Providers**로 가서 **Allow new users to sign up**을 **끄세요**.
   - 이걸 꺼야 다른 사람이 마음대로 계정을 만들어 방명록을 올릴 수 없어요.
4. **Authentication → Users → Add user → Create new user**에서 운영자 계정을 하나 만드세요.
   - 이메일과 비밀번호를 정하고, **Auto Confirm User**를 체크하세요.
   - 이 계정으로 전시장 아이패드에 로그인해요.
5. **Project Settings → API**(또는 **Data API**)에서 두 값을 복사해요.
   - Project URL (예: `https://abcd1234.supabase.co`)
   - anon public key (긴 문자열)
6. `config.js`를 열어 두 값을 넣어요.
   ```js
   SUPABASE_URL: "https://abcd1234.supabase.co",
   SUPABASE_ANON_KEY: "eyJhbGciOi....",
   ```
   - anon key는 사이트에 공개돼도 괜찮은 키예요. 방명록 남기기와 삭제는 로그인한 운영자만 할 수 있게 막아 뒀어요.
   - **service_role** 키는 절대 넣지 마세요.

전시 제목, 안내 문구, 표지에 찍히는 전시명(`stamp`), 녹화 길이도 `config.js`에서 바꿀 수 있어요.

## 2. Vercel 배포 (약 5분)

1. GitHub에 새 저장소(예: `exhibition-guestbook`)를 만들고 `index.html`, `config.js`를 올려요.
   - 웹에서 **Add file → Upload files**로 올리면 돼요.
2. https://vercel.com → **Add New… → Project**에서 그 저장소를 **Import**해요.
3. Framework Preset은 **Other**를 고르고, 다른 설정은 그대로 둔 채 **Deploy**를 누르세요.
4. `https://exhibition-guestbook.vercel.app` 같은 주소가 생겨요.
   - 카메라는 https 주소에서만 동작하는데, Vercel 주소는 자동으로 https예요.

나중에 문구를 고치려면 GitHub에서 `config.js`를 수정하세요. Vercel이 1분 안에 자동으로 다시 배포해요.

## 3. 전시장 아이패드 세팅

1. Safari로 Vercel 주소를 열어요.
2. **운영자 로그인**을 누르고 1단계 4번에서 만든 계정으로 로그인해요.
   - 한 번 로그인하면 계속 유지돼요.
3. 카메라·마이크 허용 창이 뜨면 **허용**을 누르세요.
   - 매번 묻지 않게 하려면 주소창 왼쪽 페이지 설정 버튼(**aA** 모양) → **웹사이트 설정**에서 카메라와 마이크를 **허용**으로 바꾸세요.
4. **설정 → 디스플레이 및 밝기 → 자동 잠금 → 안 함**으로 바꿔요.
5. **설정 → 손쉬운 사용 → 사용법 유도 접근**을 켠 뒤, 사이트 화면에서 측면 버튼을 세 번 눌러 시작하세요.
   - 관람객이 다른 앱이나 탭으로 나가지 못하게 돼요.

## 4. 사용 방법

- **관람객 순서:** 녹화 시작 → 3초 카운트다운 → 이야기하기 (최대 20초, 말한 내용이 프레임 아래에 자막으로 뜸) → 녹화 끝내기 → 프레임·이름 고르기, 자막 고치기 → 방명록 남기기
- **방명록 모아보기:** 표지 사진을 누르면 영상과 소리가 재생돼요.
  - 주소 끝에 `#gallery`를 붙여 공유하면 다른 사람도 볼 수 있어요. 보기만 가능하고 남기기는 안 돼요.
- **관리자 모드:** 로그인한 기기에서 모아보기 오른쪽 위 **관리** 버튼을 누르거나, 전시 제목을 2.5초 동안 누르고 있으면 켜져요.
  - **보관하기:** 방명록 화면에서만 숨겨요. 관리자 모드에서는 흐리게 '보관됨'으로 보이고, **다시 보이기**로 되돌릴 수 있어요.
  - **삭제:** 영상·표지 파일과 기록을 Supabase에서 완전히 지워요. 되돌릴 수 없어요.

## 5. 처음에 꼭 확인할 것

- [ ] 아이패드에서 한 번 녹화하고 저장한 뒤, 모아보기에서 **소리가 나오는지** 확인
- [ ] 말하는 동안 **자막이 뜨는지** 확인
- [ ] 자막은 뜨는데 저장된 영상에 소리가 없다면, `config.js`의 `liveCaption`을 `false`로 바꾸세요.
  - 아이패드는 음성 인식과 녹음이 마이크를 함께 쓰다가 충돌하는 경우가 있어요. 이 경우 소리를 지키려면 자막을 꺼야 해요.
  - 자막을 꺼도 확인 화면에서 관람객이 직접 한마디를 적을 수 있어요.
- [ ] 아이패드 자막은 Apple 음성 인식을 써요. Wi-Fi가 연결돼 있어야 해요.

## 용량 참고

20초 영상 하나가 3~4MB 정도예요. Supabase 무료 플랜은 저장 용량 제한이 있으니(현재 1GB 안팎, 요금 정책은 바뀔 수 있어요), 전시 중간에 **Storage** 메뉴에서 사용량을 한 번씩 확인하세요.
