## Purpose

Short, actionable guidance for AI coding agents working on the StudentLink Flutter app.
Use these rules and file pointers to make focused, safe changes that match project conventions.

## Big picture (quick)
- Flutter mobile app (entry: `lib/main.dart`).
- Single-codebase, cross-platform: Android and iOS folders present; UI built with `MaterialApp` + named routes (`lib/routes/app_routes.dart`).
- Design system held in `lib/theme/app_theme.dart` (colors, typography via `google_fonts`).
- Shared exports and utilities in `lib/core/app_export.dart` (used widely across screens).

## Critical rules & constraints (do not change)
- Do not add local fonts; the project uses `google_fonts` (see `pubspec.yaml` and `lib/theme/app_theme.dart`).
- Asset directories are locked: only use `assets/` and `assets/images/` (see `pubspec.yaml`). Do not introduce new top-level asset dirs.
- Preserve the custom error handling and orientation lock in `lib/main.dart` (ErrorWidget.builder and portrait-only SystemChrome call).
- Keep `Sizer` usage: UI uses percent-based sizing (e.g., `6.w`, `3.h`) — prefer Sizer helpers when changing layout in presentation screens.

## Project-specific patterns to emulate
- Navigation: Named routes are declared in `lib/routes/app_routes.dart` and referenced by string constants (e.g., `AppRoutes.homeDashboard` / `'/home-dashboard'`). Register new screens there and add imports at the top of the file.
- App shell: `MaterialApp` is configured in `lib/main.dart` with `routes` and `initialRoute`. Avoid changing the `builder` MediaQuery wrapper that fixes text scaling.
- Theming: Use `AppTheme` colors and text styles rather than hard-coded values. App-wide palette and theme helpers live in `lib/theme/app_theme.dart`.
- AppBar: The app uses `lib/widgets/custom_app_bar.dart` with contextual actions driven by `ModalRoute.of(context)?.settings.name` — prefer using that pattern for adding route-specific actions.
- Login screen is mocked (`lib/presentation/login_screen/login_screen.dart`) — tests and local flows may rely on those sample credentials; keep mock code boundaries clear when adding real auth.

## Integrations & notable deps
- Networking: `dio` is used for HTTP calls. Look for API wrappers under `lib/core` if present (none auto-detected — create one following existing exports).
- Connectivity & local cache: `connectivity_plus` and `shared_preferences` are exported in `lib/core/app_export.dart` and used across screens.
- Media: `cached_network_image`, `image_picker`, `camera`, and `permission_handler` are available — follow existing permission and error handling patterns (see usage in presentation widgets if modifying media flows).

## Build / run / debug (commands)
Use the Flutter toolchain. From the repo root:

```powershell
flutter pub get
flutter run -d <device id>   # or let IDE choose device
flutter build apk --release  # Android release
flutter build ios --release  # iOS release (macOS required)
flutter test                 # run unit/widget tests
```

## Quick examples (how to change safely)
- Add a route: import the screen in `lib/routes/app_routes.dart`, add a const key and map entry. Use the same WidgetBuilder style as existing entries.
- Theme-safe color: use `AppTheme.primaryNavy` instead of hex literal.
- Sizer-aware spacing: prefer `EdgeInsets.symmetric(horizontal: 6.w)` over fixed pixel values for responsive layouts.

## Where to look first when debugging
- Layout / scaling issues: `lib/main.dart` (Sizer + MediaQuery builder) and `lib/theme/app_theme.dart`.
- Navigation / missing screens: `lib/routes/app_routes.dart` and `lib/core/app_export.dart` (exports routes).
- AppBar behaviors: `lib/widgets/custom_app_bar.dart`.
- Error presentation: `lib/widgets/custom_error_widget.dart` (referenced from `main.dart`).

## Agent workflow contract (inputs / outputs / success)
- Inputs: small PRs limited to single feature/bug, reference to changed files, brief test plan.
- Output: compile-clean changes, unit or widget test when behavior changes, and README or code comment noting reason.
- Success: app builds (flutter pub get + flutter run) and UI conforms to `AppTheme` and `Sizer` patterns.

If anything above is unclear or you want the file to include additional examples (API wrapper patterns, test examples, or CI steps), tell me what to add and I will iterate.

## Role prompts (pre-made)
This repo already contains a set of role-based prompt templates you can use to adopt a focused role when making changes. They live in `.github/prompts/` and are safe to reuse as starting points.

Available prompts (files):
- `ai-engineer.md`
- `analytics-reporter.md`
- `backend-architect.md`
- `brand-guardian.md`
- `devops-automator.md`
- `experiment-tracker.md`
- `feedback-synthesizer.md`
- `frontend-developer.md`
- `infrastructure-maintainer.md`
- `joker.md`
- `mobile-app-builder.md`
- `prompts.prompt.md`
- `rapid-prototyper.md`
- `sprint-prioritizer.md`
- `studio-coach.md`
- `support-responder.md`
- `test-writer-fixer.md`
- `ui-designer.md`
- `ux-researcher.md`
- `visual-storyteller.md`
- `whimsy-injector.md`

How to use them:
- Pick the role file that matches the task (for example, use `mobile-app-builder.md` for screen/layout changes or `test-writer-fixer.md` when adding tests).
- When composing an instruction to an AI agent, start by loading the appropriate prompt and then append the project-specific facts you care about (files, routes, themes).
- Keep the agent's scope small: prefer one-issue-per-PR and include a short test plan.

If you want, I can extract any of these prompt templates into a short, actionable checklist tailored to this project (for example: "mobile-app-builder -> add route -> update `app_routes.dart` -> add widget -> unit test").
