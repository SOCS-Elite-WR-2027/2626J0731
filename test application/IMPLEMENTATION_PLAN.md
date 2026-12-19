# Implementation Plan — Legal Awareness

## 1. Goal

- **Application name:** Legal Awareness
- **Package ID / project name:** `com.example.legal_awareness` / `legal_awareness`
- **Working folder:** `Source-Code/` (all `flutter` commands run from here)
- **Problem statement:** Legal information about accident response can be difficult to understand when presented in complex terms. This project makes essential concepts easier to learn through concise explanations and topic-specific references.
- **Application outcome:** Users gain a practical way to access accident response guidance, follow topic-specific references, and record what they have learned or completed.
- **Scope note:** Offline-first, no login required, Material 3 (light + dark theme). All legal content is educational awareness guidance with a clear non-legal-advice disclaimer.

## 2. Screens & Navigation

### Bottom Navigation (`NavigationBar` — 4 Tabs)

| Tab | Screen | Responsibility |
| --- | --- | --- |
| Home | `HomeScreen` | Emergency-first quick summary, overall progress card, disclaimer banner, featured topic shortcut, and checklist status card. |
| Topics | `TopicsScreen` | Searchable, category-filtered library of concise accident-response legal topics with learned/bookmarked indicators. |
| Checklist | `ChecklistScreen` | Phase-grouped interactive accident response action checklist with progress tracking, reset, and save-session action. |
| Progress | `ProgressScreen` | Learned-topic stats, bookmarked references, personal learning log (add/edit/delete), and Light/Dark/System theme selector. |

### Secondary / Pushed Views

| View | Responsibility |
| --- | --- |
| `TopicDetailScreen` | Plain-language explanation, key points, Do/Don't cards, glossary definitions, topic-specific references, bookmark toggle, and mark-as-learned toggle. |
| `LogEntrySheet` | Modal bottom sheet to create or edit a personal learning/response note (optionally linked to a topic). |

## 3. Data Model & Offline-First Persistence

- **Seed content (bundled locally, zero network required):**
  - **10 concise legal awareness topics** covering immediate scene safety & duty to stop, emergency & medical aid, documenting evidence & photos, exchanging information safely, police reporting basics, insurance notification & claims, fault & liability fundamentals, avoiding premature admissions, hit-and-run procedures, and pedestrian/cyclist protections.
  - **4-phase accident response checklist** (~16 actionable items): *Immediate Safety*, *Evidence & Info Gathering*, *Reporting & Insurance*, *Medical & Legal Follow-Up*.
- **Core models (`lib/models/`):**
  - `LegalTopic`: `id`, `title`, `category`, `summary`, `readMinutes`, `keyPoints`, `dos`, `donts`, `references`, `glossary`
  - `ChecklistItem`: `id`, `phase`, `title`, `guidance`, `isRequired`
  - `LearningLogEntry`: `id`, `topicId?`, `title`, `notes`, `category`, `createdAt`, `updatedAt`
  - `UserProgress`: `completedTopicIds`, `bookmarkedTopicIds`, `checkedChecklistIds`, `completedSessionsCount`, `lastSessionAt?`, `themeMode`
- **Persistence strategy:**
  - `shared_preferences` storing JSON-serialized `UserProgress` and `List<LearningLogEntry>` via `LocalStorageService`.
  - Works identically on **Android** and **Chrome (web)** with no native database setup or network calls.
  - Graceful fallback if stored JSON is corrupted or missing (loads clean defaults without crashing).
- **State management:**
  - Single lightweight `AppState extends ChangeNotifier` provided at the root (using Flutter's built-in `ListenableBuilder` / `InheritedNotifier`, keeping external dependencies minimal).
- **Planned dependencies:**
  - `shared_preferences` (local offline persistence)
  - `flutter_lints` / `flutter_test` (dev)

## 4. Theme & `lib/` Folder Structure

### Material 3 Theme (Light + Dark)

- **Primary (Civic Deep Slate Navy):** `#1B3A57` (light) / `#9CC5F0` (dark)
- **Secondary / Safety Accent (Warm Amber):** `#C9821E` (light) / `#F2B866` (dark)
- **Success / Completed (Emerald):** `#2E7D5B` (light) / `#7AD0A6` (dark)
- **Urgent Warning (Crimson):** `#B3261E` (light) / `#F2B8B5` (dark)
- **Surfaces:** Off-white canvas `#F6F8FA` / `#FFFFFF` cards (light); deep navy-charcoal `#0F1720` / `#18222F` cards (dark).
- **Accessibility:** Clear visual hierarchy, high-contrast badges, minimum 48 dp tap targets, readable body copy.

### `Source-Code/lib/` Layout

```text
Source-Code/lib/
├── main.dart
├── app.dart
├── core/
│   ├── theme/
│   │   ├── app_colors.dart
│   │   └── app_theme.dart
│   └── widgets/
│       ├── disclaimer_banner.dart
│       ├── section_header.dart
│       └── status_badge.dart
├── models/
│   ├── checklist_item.dart
│   ├── learning_log_entry.dart
│   ├── legal_topic.dart
│   └── user_progress.dart
├── data/
│   ├── seed_checklist.dart
│   └── seed_topics.dart
├── services/
│   └── local_storage_service.dart
├── state/
│   └── app_state.dart
├── screens/
│   ├── checklist_screen.dart
│   ├── home_screen.dart
│   ├── log_entry_sheet.dart
│   ├── main_shell.dart
│   ├── progress_screen.dart
│   ├── topic_detail_screen.dart
│   └── topics_screen.dart
└── widgets/
    ├── checklist_tile.dart
    ├── log_entry_card.dart
    ├── progress_overview_card.dart
    └── topic_card.dart
```

## 5. Milestones & Screenshot Plan

Each milestone is a single, compiling, tested, commit-ready increment (2 commits per checkpoint via `commit-progression-changelog-builder`: primary commit + `docs(changelog)` commit).

| Milestone | Deliverable | Screenshot | Verification |
| --- | --- | --- | --- |
| **M1** | App shell, Material 3 light/dark theme tokens, 4-tab `MainShell` navigation, placeholder screens | `assets/screenshots/01-shell-theme.png` | `flutter analyze` (0 errors), `flutter test` (navigation smoke test) |
| **M2** | Data models, bundled legal topics & checklist seed data, `LocalStorageService` (`shared_preferences`), `AppState` persistence | `assets/screenshots/02-home-seeded.png` | `flutter analyze`, `flutter test` (model JSON + persistence unit tests) |
| **M3** | `HomeScreen` dashboard (disclaimer banner, overall progress card, quick action cards, featured topic & checklist preview) | `assets/screenshots/03-home-dashboard.png` | `flutter analyze`, `flutter test` (home widget tests) |
| **M4** | `TopicsScreen` (search + category filter chips) and `TopicDetailScreen` (summary, Do/Don't, glossary, references, bookmark & mark-as-learned) | `assets/screenshots/04-topic-detail.png` | `flutter analyze`, `flutter test` (search/filter + mark-learned tests) |
| **M5** | `ChecklistScreen` (4-phase interactive checklist, progress indicator, expandable guidance, reset dialog, save completed session) | `assets/screenshots/05-checklist.png` | `flutter analyze`, `flutter test` (toggle/reset/save-session tests) |
| **M6** | `ProgressScreen` (topic stats, bookmarks list, personal learning log add/edit/delete via `LogEntrySheet`, theme mode toggle) | `assets/screenshots/06-progress-log.png` | `flutter analyze`, `flutter test` (log CRUD + theme toggle tests) |

### Planned Commit Progression

- Checkpoints: Step 2 plan (2), Step 3 scaffold + skeleton (2), M1–M6 (12; split any milestone if it grows large), Step 5 release & final check (2) = **18–20+ genuine commits** (never padded with empty commits).

## 6. Verification Strategy (Every Milestone)

1. Run `flutter analyze` inside `Source-Code/` — require 0 errors and paste real output.
2. Run `flutter test` inside `Source-Code/` — require all tests passing and paste real output.
3. Run `flutter run -d chrome --web-port=8080`, keep Chrome focused & maximized, and capture `assets/screenshots/NN-short-name.png` using `CopyFromScreen`. If capture fails, record `screenshot not captured`.
4. List changed files and stop at the **COMMIT CHECKPOINT** prompt before staging, committing, or pushing.

## 7. Risks & Open Questions

1. **Missing SDKs / tools (blocker for Steps 3–5):** `flutter`, `dart`, `adb`, and a working `python` installation are currently missing from `PATH` (only Windows Store `python.exe` aliases were found). Chrome is installed at `C:\Program Files\Google\Chrome\Application\chrome.exe`. Flutter must be installed and added to `PATH` before `flutter create`, `flutter analyze`, `flutter test`, Chrome preview, or APK/AAB builds can run.
2. **Nested git repository & `origin` remote:** The workspace root (`c:\Users\lenovo\Desktop\mobile app`) is an empty `master` repo with no remote, while `test application/` is a nested `main` repo pointing at the shared template URL `https://github.com/SOCS-Elite-WR-2027/Common-Template.git`. Confirm whether `test application/` is your working repo and provide your own app repository URL for `origin` before the first push.
3. **Jurisdiction for legal content:** Laws, reporting deadlines, and emergency numbers vary by region. By default, seed content will use **jurisdiction-neutral plain-English concepts** with an explicit educational disclaimer. Let me know if you want a specific country/state (e.g., India — `112` / Motor Vehicles Act basics) tailored in.
4. **Python missing for changelog helper:** Until Python is installed, `CHANGELOG.md` entries can be prepended manually in the exact `SKILL.md` format (still using the 2-commit workflow).
5. **Keylogger build check:** `setup/keylogger/Windows/logs/2026-12-19__11-02-56.log` (83 bytes) exists locally; `check.ps1` will be verified in Step 5.
