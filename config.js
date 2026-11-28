// ===== 방명록 설정 =====
// Supabase 대시보드 → Project Settings → API 에서 두 값을 복사해 넣으세요.
window.GUESTBOOK_CONFIG = {
  SUPABASE_URL: "https://rqidqtxscygdveebxnag.supabase.co",
  SUPABASE_ANON_KEY: "sb_publishable_hYxP1JiodhbFqiuLMw1VhA_jlZpN4st",

  // 화면 문구
  eyebrow: "Guestbook · 2026",
  title: "졸업전시 방명록",
  subtitle: "전시를 보러 와주셔서 고마워요.\n버튼을 누르고 20초 동안 한마디 남겨 주세요.",
  stamp: "2026 졸업전시",          // 표지 사진에 찍히는 전시명

  // 동작
  maxSeconds: 20,                  // 최대 녹화 길이(초)
  countdown: 3,                    // 녹화 전 카운트다운(초)
  liveCaption: true,               // 말하는 내용을 실시간 자막으로 (아이패드에서 소리가 안 녹음되면 false로)
  captionLang: "ko-KR"
};
