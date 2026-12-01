# Deploying Font V

[한국어](DEPLOYMENT.ko.md) · English

## Before a release

1. In GitHub Actions, check the results of [Verify Font V](../.github/workflows/verify.yml) for the source you plan to ship. For changes to native font features, check the relevant platform integration runs as well. Use a successful [Desktop builds](../.github/workflows/desktop.yml) run for the same app and test sources when preparing Windows Store or macOS TestFlight packages.
2. Check the version in [pubspec.yaml](../pubspec.yaml) and choose a build number that the target store will accept. Confirm that the app opens in Korean and English and falls back to English when the device has neither language in its preferences. Verify the Help and Privacy links in both languages.
3. Prepare the store listing, release notes, review information, and screenshots in Korean and English where the store supports these localizations. Use the [privacy policy](https://jhoon-dev.github.io/font-v/privacy/#english), [GitHub Issues](https://github.com/jhoon-dev/font-v/issues), and the [Font V website](https://jhoon-dev.github.io/font-v/) for the corresponding public links. The AdMob seller file is served from the root of the developer website registered for AdMob. Check that file before changing the store's developer website.

## iOS and macOS

1. Run [iOS TestFlight](../.github/workflows/ios-testflight.yml) or [macOS TestFlight](../.github/workflows/macos-testflight.yml) on `main` with a new `build_number`. For macOS, supply the successful `Desktop builds` run ID as `verified_run_id`. For iOS, select the desired `ads_mode`, either Google test ads (`test`, the default) or Font V's live ads (`live`).
2. Confirm that App Store Connect processed the build and that TestFlight shows it for the intended internal testers. If the upload completed and only internal distribution needs to finish, use the same build number with `distribute_only=true`. The macOS workflow still requires `verified_run_id`.
3. For public release, select the build you verified in App Store Connect. Fill in the localizations and review information, then submit the version separately. If the reviewer requests recordings and test results, record the build you intend to submit and replace the historical build numbers in the [recording guide](app-store-review/recording-guide.en.md) and [review notes template](app-store-review/ios-review-notes.txt) with the submission's details.

## Android

1. Run [Android internal bundle](../.github/workflows/android-internal.yml) on `main`. Set `build_number` to a version code above the previous Google Play release and select `ads_mode` for the intended track.
2. Download the signed AAB from `FontV-Play-internal-AAB` after the workflow's release startup checks pass. Upload it to the intended Google Play track in Play Console.
3. Review the Korean and English listing and release notes, privacy URL, app access, Data safety, and Ads declarations. Check the release status in Play Console after submitting changes.

## Windows

1. Run [Windows Store package](../.github/workflows/windows-store.yml) on `main` with `verified_run_id` from `Desktop builds`. Use the `identity_name`, `publisher`, and `publisher_display_name` values from Partner Center. Set `version` to a higher four-part Store version ending in `0`.
2. Download the unsigned Store MSIX from `FontV-Windows-Store-MSIX` and upload it in Partner Center. [Desktop packaging details](DESKTOP.md)
3. Add the [Korean and English listings and store assets](../store-assets/README.md). Review the privacy URL, capabilities, screenshots, and Store validation status before submitting.

## GitHub Pages and Releases

- Site source lives in [`site/apps/fontv/`](../site/apps/fontv/). Copy the static files to the root of `gh-pages` and include the repository's [`LICENSE`](../LICENSE) as `license.txt`. GitHub Pages publishes the branch root. Confirm the homepage, support page, both policy languages and license open after deployment. [Font V website](https://jhoon-dev.github.io/font-v/)
- In [GitHub Releases](https://github.com/jhoon-dev/font-v/releases), use the tag for the version being announced. Include both language sections and list the supported platforms, version and build numbers, user-visible changes, and verified store or installer links. Describe availability based on the actual rollout state in each store.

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
