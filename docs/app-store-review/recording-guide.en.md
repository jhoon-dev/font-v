# Font V physical-device review recording

[한국어](recording-guide.ko.md) · English

Prepared November 9, 2026, Korea Standard Time. Apple ID `6831850547`, bundle ID `app.toolmoa.fontv`.

## Apple's request

At 11:34 a.m. KST on November 9, Apple sent **Guideline 2.1 - Information Needed - New App Submission**. The reviewer requested a recording of the app launching and following a typical user flow on a physical device running the latest OS, physical-device QA, and details on the app's purpose, audience, usage, external services, regional differences, regulated activities, and protected material.

The rejected submission used **2.0.0 (9)**. The plan for this review was to record and test **TestFlight 2.0.0 (11)**, which included the new features and shared header, and then select that same build for resubmission. Confirm the installed build before recording. If the build changes, make the recording, review notes, and submission match.

## Before recording

1. Update the physical iPhone or iPad to the latest compatible public OS and install Font V **2.0.0 (11)** from TestFlight for this review. Confirm the version and build in TestFlight.
2. Record the device model, exact iOS or iPadOS version, build, and date in [physical-device-results.csv](physical-device-results.csv). Prevent notifications from exposing personal information during the recording.
3. Use sample text such as `Hello Font V / 안녕하세요 / 12345` and a collection named `Review fonts`. For import, prepare a TTF or OTF you have permission to use in Files. System font browsing works without a sample file.
4. Start Screen Recording from Control Center, return to the Home Screen, and tap Font V. The device saves the recording in Photos. Voice narration is optional.

## Suggested recording sequence

Allow about three to five minutes to show the following steps at a readable pace.

| Step | Action | What to show |
| --- | --- | --- |
| 1 | Launch Font V from the Home Screen | The device's font catalog opens directly |
| 2 | Expand and collapse a family, tap the index, and search by name | Families, styles, and quick navigation |
| 3 | Open a face, enter text, apply a sample, and change text size and colors | Live preview, input, and keyboard behavior |
| 4 | Change letter spacing, line height, and alignment, then check character coverage | Updated typography and supported or missing characters |
| 5 | Bookmark a face, then open Favorites | The bookmarked face appears |
| 6 | Open Compare and select two different faces | The same text appears side by side |
| 7 | Create `Review fonts`, add a face, and open the collection | The named collection and its members |
| 8 | Open Save or share image, preview the PNG, save to Files, and open and dismiss the share sheet | PNG export, the Files picker, and the iOS share sheet |
| 9 | Import the prepared TTF or OTF and preview it | The app reads the local copy and keeps the original file intact |
| 10 | Change the theme, switch between English and Korean, and open the privacy policy | The Font V header, both app languages, and the policy |
| 11 | Quit from the app switcher, reopen, and check Favorites and Collections | Saved preferences and collections persist |

Record steps to reproduce any failures in the results file. Ads can vary by review status, region, consent, and network. Leave live ads alone and verify that font browsing works regardless of ad availability.

## iPad and extra QA

Apple requested QA on the supported device platforms. For this review, record the full flow on iPhone and the main flows on iPad. On iPad, check the catalog and detail layout, portrait and landscape, keyboard, file picker, PNG saving, share popover, and data after restarting. Record results only for devices actually tested.

Also check a small screen, large system text, back navigation, returning from the background, offline browsing, and preference restoration on physical hardware. Record simulator results separately from physical-device QA.

## Delivery and resubmission

Use a filename such as `FontV-iPhone-2.0.0-11-20261109.mov`. A device-generated `.mp4` also works. Provide the original screen recording with the device model, exact OS, build, test date, and pass or fail results.

Complete the `[PENDING]` fields in the [English review notes](ios-review-notes.txt) or [Korean review notes](ios-review-notes.ko.txt) from the actual test results. Add all six sections to App Review Information, attach the recording using a supported method or share a link the reviewer can open without signing in, and check playback. For the review described here, select build 11 before resubmitting.

[Font V review message](https://appstoreconnect.apple.com/apps/6831850547/distribution/reviewsubmissions/details/f4046e23-f7e4-4946-8612-9a5a8444409e) · [Apple review information](https://developer.apple.com/help/app-review/before-submitting-for-review/complete-review/) · [Screen recording on iPhone and iPad](https://support.apple.com/en-us/102653)
