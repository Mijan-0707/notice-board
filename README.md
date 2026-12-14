# Notice 101

A calm, scannable single-screen student notice board built with Flutter, **Riverpod** (`flutter_riverpod` + `riverpod_annotation` codegen), **GoRouter**, **Dio**, **Freezed**, and **Easy Localization**, following clean feature-first layering (`features/notices/{data,domain,presentation}`).

## How to Run

1. Ensure Flutter (stable, Dart 3) is installed.
2. Fetch dependencies and generate code (`freezed`, `json_serializable`, `riverpod_generator`):
   ```bash
   flutter pub get
   dart run build_runner build --delete-conflicting-outputs
   ```
3. Run the app:
   ```bash
   flutter run
   ```
4. Verify formatting, static analysis, and tests:
   ```bash
   dart format .
   flutter analyze
   flutter test
   ```

## Features Implemented

### Core
- **Single-screen Notice Board**: Displays 12 bilingual notices (English & Bangla) loaded from `assets/mock/notices.json` through a `Dio` mock interceptor with a 5-second initial fetch delay.
- **Loading, Empty, and Error States**:
  - **Loading**: Animated skeleton placeholders visible during the 5-second mock fetch.
  - **Empty**: Friendly empty state for both an empty API response and an empty `Unread` filter (*"You're all caught up"*).
  - **Error**: Friendly error view with a **Retry** button.
- **Expand in Place & Optimistic Mark-as-Read**: Tapping an unread notice expands its full body in place, decrements the unread badge immediately, and persists the read state to `SharedPreferences` so it survives app restarts. In the **Unread** filter, a newly tapped notice stays visible and expanded until collapsed or you switch filters.
- **Optimistic Mark All Read & Kindly Rollback**: Both single-notice reads and **Mark all read** roll back cleanly on failure and show a snackbar with a **RETRY** action (no raw errors). Double-tap guards prevent duplicate in-flight requests.
- **Non-color Unread Indicators**: Unread items stand out via a leading dot indicator, tinted icon badge, bold title, `"New"` pill, and border contrast; read items fade back.
- **Light & Dark Themes + Localization**: Uses the brief's palette (`#0891B2`, `#E6F6FA`, `#0F2530`, `#E5484D`) and `easy_localization` (`assets/translations/{en,bn}.json`) with zero hard-coded user strings.

### Bonus
- **Category Filter Chips**: `All`, `Unread`, `Exams`, `Classes`, `General`.
- **Swipe to Mark Read / Unread**: Swipe left on any notice card to toggle read state with an **UNDO** snackbar.
- **Attachment Chip**: Notices with links display an attachment chip.
- **Demo & Debug Controls (`tune` icon in AppBar)**: One-shot switches to simulate **Fail next load once**, **Fail next save once**, **Empty response**, switch **Language** (`English` / `বাংলা`), toggle **Light / Dark** theme, and **Reset read states**.

## Key Decisions

1. **Riverpod Codegen + Clean Layering**: `NoticeNotifier` (`@riverpod`) and `NoticeState` (`@freezed`) live in `presentation/providers/`. `noticeRepositoryProvider` is declared in `domain/repositories/notice_repository.dart` and overridden in `main.dart` inside `ProviderScope`, so screens and presentation never import `data/`.
2. **Dio Mock Interceptor**: `MockNoticeApi` uses a real `Dio` instance with a custom `Interceptor` simulating `GET /notices`, `GET /notices?filter=unread`, `POST /notices/{id}/read`, `POST /notices/{id}/unread`, and `POST /notices/read-all` while keeping read flags in memory.
3. **Local Persistence**: `NoticeLocalStorage` stores read/unread overrides in `SharedPreferences` so state survives app restarts without mutating bundled assets.

## What Was Cut / Deferred

- Opening external attachment URLs in an in-app browser/launcher (`url_launcher` was omitted to keep dependencies minimal; tapping an attachment chip shows a localized confirmation snackbar).
- Automated golden/screenshot capture scripts.

## What I Would Do With More Time

- Add `url_launcher` integration for real attachment links.
- Add pagination / search and subtle haptic feedback on swipe actions.
- Add golden tests for Light/Dark and English/Bangla layouts.

## AI Usage Log

1. Inspected `Assessment Brief.pdf` and designed the feature-first folder structure (`app/` + `features/notices/{data,domain,presentation}`).
2. Created `assets/mock/notices.json` (12 bilingual notices), `assets/translations/{en,bn}.json`, `AppColors` / `AppSpacing` / `AppTheme` (light & dark), and `go_router` configuration.
3. Implemented `@freezed` `Notice` entity & `NoticeModel`, `NoticeRepository` contract, `NoticeLocalStorage` (`SharedPreferences`), `MockNoticeApi` (`Dio` interceptor with 5s fetch delay and debug switches), and `NoticeRepositoryImpl`.
4. Implemented `NoticeNotifier` (`@riverpod`) and `NoticeState` (`@freezed`) with optimistic updates, rollback, double-tap protection, `Unread` filter expand-in-place pinning, and swipe toggle, plus UI widgets (`FilterChipsBar`, `NoticeCard`, `NoticeSkeletonList`, `NoticeEmptyView`, `NoticeErrorView`, `DebugControlsSheet`).
5. Wrote unit and widget tests (`test/notice_repository_test.dart`, `test/notice_controller_test.dart`, `test/widget_test.dart`) and verified `build_runner`, `dart format .`, `flutter analyze`, and `flutter test`.
