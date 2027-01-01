# Google Play 스토어 출시 체크리스트 — 블록팝 (Block Pop)

이 문서는 **v3.23** 기준으로 Google Play Console 등록부터 AdMob 연동, 비공개 테스트, 정식 출시까지 바로 복사·참고할 수 있도록 정리한 체크리스트입니다.

---

## 1. 이미 준비된 출시 자산

| 파일 | 용도 | 규격 / 비고 |
| --- | --- | --- |
| `store/icon_512.png` | Play 스토어 앱 아이콘 | `512×512` PNG |
| `store/feature_graphic_ko_1024x500.png` | Play 스토어 그래픽 이미지 (한국어) | `1024×500` RGB PNG (알파 없음) |
| `store/feature_graphic_en_1024x500.png` | Play 스토어 그래픽 이미지 (영어) | `1024×500` RGB PNG (알파 없음) |
| `store/screenshot_01_play.png` ~ `04_*.png` | 휴대전화 스크린샷 4장 | `1080×1920` (9:16) |
| `assets/icon_192.png` | 웹/PWA 아이콘 & 상단 로고 | `192×192` PNG |
| `privacy.html` | 개인정보 처리방침 (한/영) | `https://qkrrhd3-blip.github.io/block-pop-200/privacy.html` |
| `app-ads.txt` | AdMob 인증 파일 템플릿 | *아래 도메인 루트 안내 필독* |
| `manifest.json` | PWA / 앱 메타데이터 | 세로 고정 · 테마 컬러 |
| `capacitor.config.json` | Android 패키징(AAB) 설정 템플릿 | 패키지명 확정 후 사용 |

### `v3.23` 출시 모드 변경 사항
- 일반 유저에게는 **`v3.23` 진단 로그 버튼(`#diagToggleBtn`)** 및 **`전체 열기` 개발 버튼(`#unlockAllBtn`)**이 숨겨집니다.
  - 개발/테스트 시에만 URL 뒤에 **`?debug=1`**을 붙이면 두 버튼이 그대로 나타납니다.
- **레벨 & 도감 창 하단**에 12개 언어로 **`개인정보 처리방침`(`privacy.html`)** 링크를 추가했습니다.
- Android 뒤로 가기 / `Escape` 키로 열린 모달(`카드 확대` → `레벨 & 도감` → `언어 메뉴`)이 순서대로 닫히도록 처리했습니다.

---

## 2. 출시 전 본인이 직접 채워야 할 4가지 값

1. **문의 이메일**
   - `privacy.html` 안의 `your-email@example.com` (한/영 2곳)을 실제 운영 이메일로 교체하세요.
2. **✅ AdMob 게시자 ID / 앱 ID / 광고 단위 ID (`v3.29` 코드 반영 완료!)**
   - 게시자 ID (`app-ads.txt`): `pub-1589121187855891`
   - Android 앱 ID: `ca-app-pub-1589121187855891~3118394872`
   - 전면 광고 단위 ID (`blockpop_interstitial`): `ca-app-pub-1589121187855891/5393350219`
   - 보상형 광고 단위 ID (`blockpop_rewarded`): `ca-app-pub-1589121187855891/7050046819`
   - **남은 작업:** 별도 저장소 `qkrrhd3-blip.github.io` 루트에 `app-ads.txt`를 올려 `https://qkrrhd3-blip.github.io/app-ads.txt`가 열리게 하세요.
   - **주의 (정책 준수):** 테스트 중에는 본인 폰에서 **실제 광고를 직접 클릭하지 마세요** (AdMob 콘솔 `설정 → 테스트 기기`에 등록 권장).
3. **최종 패키지명 (`appId`)**
   - `capacitor.config.json`의 `com.qkrrhd3.blockpop` 확인 *(첫 Play Console 업로드 후 영구 변경 불가)*.
4. **공유 링크 (`APP_DOWNLOAD_URL`)**
   - 출시 직후 `index.html`의 `APP_DOWNLOAD_URL`을 `https://play.google.com/store/apps/details?id=최종패키지명`으로 교체하세요.

---

## 3. Google Play 스토어 등록정보 문구 (복사해서 사용)

### 한국어 (`ko-KR`)
- **앱 이름 (최대 30자):** `블록팝`
- **간단한 설명 (최대 80자):**
  `1,000레벨 8x8 블록 퍼즐! 블록을 맞춰 50장 수채화 엽서를 수집하세요`
- **자세한 설명:**
  ```text
  손끝으로 맞추고, 그림을 여는 힐링 블록 퍼즐 「블록팝」!

  • 1,000레벨의 물결형 난이도 구성 (입문·기믹·변주·HARD·BOSS)
  • 50장의 따뜻한 수채화 감성 엽서 카드 랜덤 수집 & 도감 반복 보상
  • 2겹 얼음·검은 X 돌 블록 등 퍼즐의 재미를 높이는 단계별 기믹
  • 취소 · 셔플 · 해머 · 힌트 4종 부스터
  • 새 레벨 10연승마다 부스터 보상! 연승 불꽃 도전
  • 테마별 4종 잔잔한 배경음악 무한 루프 (효과음과 개별 켜기/끄기)
  • 모은 카드는 워터마크 이미지로 저장·공유 가능
  • 한국어·영어·일본어 등 12개 언어 지원

  언제 어디서나 가볍게 한 판! 지금 50장의 수채화 엽서를 모두 모아보세요.
  ```

### English (`en-US`)
- **App name (max 30 chars):** `Block Pop`
- **Short description (max 80 chars):**
  `Relaxing 8x8 block puzzle with 1,000 levels & 50 watercolor postcards!`
- **Full description:**
  ```text
  Clear blocks, break ice seals, and reveal cozy hand-painted postcards in Block Pop!

  • 1,000 handcrafted-feel sawtooth levels (Normal, HARD & BOSS)
  • 50 collectible watercolor postcard illustrations with repeatable album rewards
  • Progressive mechanics: double ice seals and dark X stone blocks
  • 4 helpful boosters: Undo, Shuffle, Hammer & Hint
  • Win streak bonus: earn a booster every 10 newly cleared levels
  • 4 gentle looping background music themes (separate Music & SFX toggles)
  • Save & share unlocked postcards with subtle watermark badges
  • Full support for 12 languages

  Play a cozy level anytime and complete your 50-card collection!
  ```

---

## 4. Play Console 설문 입력 가이드 (AdMob 포함 기준)

- **광고 포함:** `예, 앱에 광고가 포함되어 있습니다.`
- **앱 액세스 권한:** `모든 기능 제한 없이 이용 가능` (로그인 없음)
- **카테고리:** `게임 → 퍼즐`
- **타깃 연령층:** `만 13세 이상` (어린이 대상 아님 권장)
- **개인정보 처리방침 URL:** `https://qkrrhd3-blip.github.io/block-pop-200/privacy.html`
- **데이터 보안 (Data Safety) — AdMob 기준 기본 항목:**
  - 데이터 수집/공유 여부: `예` (제3자 AdMob SDK 통해 수집/공유)
  - 수집 항목 체크:
    - **기기 또는 기타 ID** (광고 ID) — *광고 또는 마케팅, 사기 방지*
    - **대략적인 위치** (IP 기반) — *광고 또는 마케팅, 분석*
    - **앱 활동 (앱 상호작용)** — *분석, 광고 또는 마케팅*
    - **앱 정보 및 성능 (비정상 종료 로그 / 진단)** — *분석*
  - 전송 중 암호화: `예`
  - 데이터 삭제 요청 수단: 개발자 직접 저장 데이터 없음 안내 (기기 내 `localStorage`만 사용)

---

## 5. Android `.aab` 빌드 순서 (Capacitor 요약)

```bash
# 로컬 PC (Node.js 20+, Android Studio 설치 환경)
npm install
npm run prepare:www
npx cap add android
npx cap sync android
npx cap open android
```

- `android/app/src/main/AndroidManifest.xml`의 `<application>` 안에 아래 메타태그 추가:
```xml
<meta-data
  android:name="com.google.android.gms.ads.APPLICATION_ID"
  android:value="ca-app-pub-1589121187855891~3118394872" />
```
- Android Studio에서 **Release Keystore 생성(분실 절대 금지!) → Signed App Bundle (`.aab`)** 빌드
- **AdMob 정책 준수 확인 (`v3.29` `AdMobBridge` 내장):**
  - 보상형 광고는 `onRewardedVideoAdReward` 이벤트 수신 시에만 보상 지급 (조기 닫기/오류 시 미지급)
  - 전면 광고는 `LV 5`의 배수 클리어 후 전환 시에만 노출 (직전 판 보상형 시청 시 생략)
  - 유럽/영국(EEA/UK) UMP 동의 팝업(`requestConsentInfo` / `showConsentForm`) 자동 호출
  - 광고 로드 실패 시 게임 정지 없이 안내 메시지 후 복구 (게임 오버 창 자동 복구)
  - 광고 재생 중 배경음악 자동 일시정지
- Play Console **비공개 테스트**(신규 개인 계정은 **12명 이상 · 14일 연속**) 완료 후 **프로덕션 출시**!
- *(선택)* 출시 후 **Google Play Games Services Saved Games** 및 **전면 광고 제거 1회 인앱결제** 확장 가능
