# Font V 스토어 이미지와 등록 자료

한국어 · [English](README.md)

저장소 루트에서 다음 명령을 실행하면 기존 워드마크 이미지가 다시 생성됩니다.

```powershell
./tool/generate_icons.ps1
./tool/generate_desktop_icons.ps1
```

- Windows ICO·MSIX, macOS 에셋 카탈로그, 웹사이트, 일반 웹 아이콘은 반경 22%의 투명한 둥근 모서리를 사용합니다. macOS 아이콘에는 8%의 투명 여백도 적용됩니다.
- `microsoft-store-icon.png`는 Microsoft Store 앱 타일용 300px 라운드 아이콘입니다. [한국어 등록 설명](windows-listing-ko.txt), [영어 등록 설명](windows-listing-en.txt), [Windows 개인정보처리방침](windows-privacy.txt)을 함께 사용합니다. `windows-preview.png`는 실제 앱 화면을 스토어용 PNG로 변환한 이미지입니다.
- Android 적응형 아이콘은 불투명 배경과 별도의 전경 이미지로 구성되며 런처가 마스크를 적용합니다. 기본 아이콘으로 둥근 PNG를 제공하고 전경을 적응형 아이콘의 안전 영역 안에 배치합니다.
- iOS와 `app-store-icon.png`(1024px)는 불투명 이미지를 사용합니다. 모서리 마스크는 Apple이 적용합니다.
- `google-play-icon.png`(512px)는 배경이 가장자리까지 채워진 불투명 이미지입니다. Google Play가 모서리와 그림자를 적용하며, 언어별 등록에 이 파일을 업로드합니다.
- 웹 마스크 가능 아이콘은 불투명 배경을 사용하고 워드마크를 안전 영역 안에 배치합니다.

분홍색 `#D9437B` 배경과 한 줄로 그린 Segoe UI Regular 워드마크를 사용합니다.

플랫폼별 이미지 규격은 다음 문서에서 확인할 수 있습니다. [Apple 앱 아이콘](https://developer.apple.com/design/human-interface-guidelines/app-icons) · [Google Play 아이콘 규격](https://developer.android.com/distribute/google-play/resources/icon-design-specifications) · [Android 적응형 아이콘](https://developer.android.com/develop/ui/views/launch/icon_design_adaptive)
