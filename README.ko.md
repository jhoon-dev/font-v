# Font V

한국어 · [English](README.md)

개발자 **jhoon-dev**

- [GitHub 이슈로 문의](https://github.com/jhoon-dev/font-v/issues)
- [개인정보처리방침](https://jhoon-dev.github.io/font-v/privacy/)
- [MIT 라이선스](LICENSE)
- [배포 안내](docs/DEPLOYMENT.ko.md) · [Deployment guide](docs/DEPLOYMENT.md)

Font V는 iOS, Android, Windows, macOS에서 기기의 시스템 글꼴을 탐색하는 Flutter 앱입니다. 글꼴 탐색과 미리보기는 오프라인에서 사용할 수 있습니다. iOS와 Android의 목록 광고는 인터넷을 사용합니다.

글꼴을 패밀리별로 펼쳐 보거나 이름과 스타일로 검색할 수 있습니다. 오른쪽 문자 인덱스로 이동하고, 직접 입력한 문장을 미리 보며 글자 크기와 RGB·HEX 색상을 조정할 수 있습니다. 즐겨찾기와 다섯 가지 테마를 제공합니다.

- 같은 문장과 서식으로 글꼴 2~4개를 나란히 비교합니다.
- 현대 한글 완성형 11,172자를 모두 포함하는 글꼴을 찾고, 글꼴 자체가 지원하지 않는 문자를 확인합니다.
- 글자 크기와 색상에 더해 자간, 행간, 정렬을 조절합니다.
- 이름 있는 컬렉션을 만들고 관리합니다. 글꼴과 컬렉션의 연결 정보는 기기에 저장합니다.
- 글꼴 정보나 투명 배경을 선택해 PNG로 내보내고, 운영체제의 저장 대화상자나 공유 시트를 사용합니다.
- TTF·OTF 파일을 앱 저장소로 가져옵니다. 파일당 32MB, 전체 100MB와 50개 제한이 적용됩니다. SHA-256으로 중복을 판별하며, 앱에서 가져온 글꼴을 제거해도 원본 파일은 남습니다.

## 지원 환경

- Android 10 이상과 iOS 15 이상을 지원합니다. iOS와 Android의 앱 ID는 `app.toolmoa.fontv`입니다.
- Windows 10 1809 이상(x64)은 MSIX로 배포합니다. macOS 10.15 이상은 네이티브 앱과 개발용 DMG를 제공합니다.
- 브라우저에서는 UI 데모와 예시 글꼴 목록을 제공합니다.
- 영어와 한국어를 지원합니다. 기기의 언어 목록에서 처음 일치하는 언어를 쓰고, 둘 다 없으면 영어를 사용합니다. 설정에서 직접 고른 언어는 저장되며 시스템 설정보다 우선합니다.
- iOS와 Android에서는 글꼴 패밀리 8개마다 Google AdMob 네이티브 광고를 표시할 수 있습니다. 수동 배포 워크플로에서 공식 테스트 광고(`test`, 기본값)와 Font V 운영 광고(`live`)를 선택합니다.

## 실행과 배포

```sh
flutter pub get
flutter run
flutter analyze
flutter test
flutter build apk --debug
```

iOS 빌드와 서명에는 macOS와 Xcode가 필요합니다. GitHub Actions는 iOS 서명에 macOS 러너, Android 출시 번들에 Linux 러너를 사용합니다. 서명 자료는 보호된 GitHub Actions 환경에서 관리합니다.

플랫폼별 빌드, 스토어 제출, GitHub Pages 절차는 [배포 안내](docs/DEPLOYMENT.ko.md)를 참고하세요. Windows와 macOS 패키지 및 네이티브 검사에 관한 세부 정보는 [데스크톱 안내](docs/DESKTOP.md)에 있습니다. 실제 Windows 11에서 폰트 가져오기, 투명 PNG 저장, 재시작 후 상태 유지를 확인했습니다. 데스크톱에서는 광고를 표시하지 않습니다.

iOS와 macOS의 내부 TestFlight 배포, Android·Windows 스토어 제출 및 테스트 범위는 [검증 기록](docs/VERIFICATION.md)에서 확인할 수 있습니다. `Font toolkit native checks`는 iOS와 Android에서 실제 글꼴을 가져와 문자 지원·렌더링·내보내기를 검사합니다. 테스트용 Noto Sans KR 서브셋은 일반 앱 번들에서 제외되며 [SIL OFL 1.1](test/fixtures/OFL.txt)을 따릅니다.

Font V는 기존 앱의 소개와 화면을 바탕으로 다시 구현했습니다. 구조와 네이티브 글꼴 처리 방식은 [개발 안내](docs/DEVELOPMENT.md)에 정리돼 있습니다.

공개 사이트는 GitHub Pages에서 제공하며, 소스는 `site/apps/fontv/`에 있습니다. [Font V 홈페이지](https://jhoon-dev.github.io/font-v/)
