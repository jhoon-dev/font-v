# Font V 배포 안내

한국어 · [English](DEPLOYMENT.md)

## 배포 전 확인

1. GitHub Actions에서 배포할 소스의 [Verify Font V](../.github/workflows/verify.yml) 결과를 확인합니다. 네이티브 글꼴 기능이 바뀌었다면 해당 플랫폼의 통합 검사 결과도 확인합니다. Windows Store 패키지와 macOS TestFlight에는 배포할 앱·테스트 소스와 동일한 [Desktop builds](../.github/workflows/desktop.yml) 성공 실행이 필요합니다.
2. [pubspec.yaml](../pubspec.yaml)의 버전을 확인하고 대상 스토어에서 사용할 수 있는 빌드 번호를 정합니다. 앱이 한국어와 영어로 열리는지, 기기 언어 목록에 둘 다 없으면 영어로 표시되는지 확인합니다. 두 언어에서 문의와 개인정보처리방침 링크를 열어 봅니다.
3. 스토어에서 지원하는 경우 한국어와 영어로 등록 설명, 릴리스 노트, 심사 정보, 스크린샷을 준비합니다. 공개 링크는 [개인정보처리방침](https://jhoon-dev.github.io/font-v/privacy/), [GitHub Issues](https://github.com/jhoon-dev/font-v/issues), [Font V 홈페이지](https://jhoon-dev.github.io/font-v/)를 사용합니다. AdMob 판매자 파일은 AdMob에 등록된 개발자 웹사이트의 루트에서 제공합니다. 스토어의 개발자 웹사이트를 바꾸기 전에 판매자 파일을 확인합니다.

## iOS 및 macOS

1. `main`에서 새 `build_number`로 [iOS TestFlight](../.github/workflows/ios-testflight.yml) 또는 [macOS TestFlight](../.github/workflows/macos-testflight.yml)를 실행합니다. macOS에는 성공한 `Desktop builds` 실행 ID를 `verified_run_id`로 입력합니다. iOS는 `ads_mode`에서 Google 공식 테스트 광고(`test`, 기본값) 또는 Font V 운영 광고(`live`)를 선택합니다.
2. App Store Connect에서 빌드가 처리됐고 해당 내부 테스터에게 TestFlight 빌드가 표시되는지 확인합니다. 업로드를 마치고 내부 배포만 이어서 진행할 때는 같은 빌드 번호와 `distribute_only=true`를 사용합니다. macOS 워크플로에는 이때도 `verified_run_id`가 필요합니다.
3. 공개 배포는 App Store Connect에서 검증한 빌드를 선택하고, 언어별 등록 정보와 심사 정보를 채운 뒤 별도로 제출합니다. 심사자가 영상과 테스트 결과를 요청하면 제출할 실제 빌드를 촬영하고 [촬영 안내](app-store-review/recording-guide.ko.md)와 [심사 메모 양식](app-store-review/ios-review-notes.ko.txt)의 예시 빌드 번호를 실제 제출 정보로 바꿉니다.

## Android

1. `main`에서 [Android internal bundle](../.github/workflows/android-internal.yml)을 실행합니다. `build_number`에는 이전 Google Play 배포보다 높은 버전 코드를 지정하고 대상 트랙에 맞게 `ads_mode`를 선택합니다.
2. 워크플로의 출시 시작 검사가 통과하면 `FontV-Play-internal-AAB`에서 서명한 AAB를 받아 Play Console의 대상 트랙에 업로드합니다.
3. 한국어와 영어 등록 설명 및 릴리스 노트, 개인정보 URL, 앱 액세스, 데이터 보안, 광고 관련 선언을 확인합니다. 변경 사항을 제출한 뒤 Play Console에서 출시 상태를 확인합니다.

## Windows

1. `main`에서 [Windows Store package](../.github/workflows/windows-store.yml)를 실행합니다. `verified_run_id`는 `Desktop builds`의 성공 실행 ID를 사용합니다. `identity_name`, `publisher`, `publisher_display_name`에는 Partner Center에 등록한 값을 넣습니다. `version`에는 이전보다 높고 네 번째 숫자가 `0`인 네 자리 버전을 지정합니다.
2. `FontV-Windows-Store-MSIX`의 서명되지 않은 Store용 MSIX를 내려받아 Partner Center에 업로드합니다. [데스크톱 패키징 세부 사항](DESKTOP.md)
3. [한국어·영어 등록 문구와 스토어 자료](../store-assets/README.ko.md)를 등록합니다. 개인정보 URL, 앱 기능 권한, 스크린샷, 스토어 검증 결과를 확인한 뒤 제출합니다.

## GitHub Pages 및 Releases

- 사이트 소스는 [`site/apps/fontv/`](../site/apps/fontv/)에 있습니다. 정적 파일을 `gh-pages`의 루트에 옮기고 저장소의 [`LICENSE`](../LICENSE)를 `license.txt`로 함께 둡니다. GitHub Pages는 이 브랜치의 루트를 게시합니다. 배포 후 홈페이지, 도움말, 두 언어의 개인정보처리방침, 라이선스가 열리는지 확인합니다. [Font V 홈페이지](https://jhoon-dev.github.io/font-v/)
- [GitHub Releases](https://github.com/jhoon-dev/font-v/releases)에서는 안내할 버전의 태그를 사용합니다. 한국어와 영어로 변경 사항, 지원 플랫폼, 버전과 빌드 번호, 확인된 스토어 또는 설치 링크를 적습니다. 각 스토어의 실제 배포 상태를 기준으로 공개 여부를 안내합니다.

```markdown
## 한국어

- 변경 사항과 지원 플랫폼
- 버전·빌드 번호 및 배포 상태
- 설치 또는 스토어 링크

## English

- Changes and supported platforms
- Version, build numbers, and rollout status
- Installation or store links
```
