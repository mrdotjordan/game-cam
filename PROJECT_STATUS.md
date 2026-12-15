# Classroom Motion Arcade — handoff
Deadline: Thursday, December 17, 2026.
Branch: english-classroom. Keep main unchanged until review.

## Baseline verification — Codex, December 14, 2026

Baseline implementation and validation commit: `246e13a2596cd5045434c3ee8519e288bb40ff8b`. The following documentation commit records this delivery reference.

- Pulled `origin/english-classroom` with `--ff-only`; source baseline `ab94aa73271fcbc2e6133149f013c57d8a1c1e88` was already current. Working tree was clean. Main remains at `7a4a1b542b0c5c90966408de3022d69b36422b7c`.
- Verified the desktop installations: Node.js 26.15.0 and pnpm 10.34.10. The Codex runtime exposes separate Node 24.24.0 / pnpm 11.25.0. Also tested official portable Node 22.24.0 with the project's pinned pnpm 10.0.0, without changing global installations.
- Installed all 429 locked dependencies. Windows sandbox restrictions rejected pnpm directory symlinks; the hoisted layout fixes dependency linking. Newer pnpm also tried a project-registration symlink. `install.bat` explicitly uses pnpm 10.0.0 through npx, avoiding that path and global package-manager changes. Approved only esbuild/workerd dependency build scripts; both rebuilt successfully.
- All 20 test files / 182 tests passed. TypeScript checking and production build passed. No gameplay source changes were needed; all seven registered games remain intact.
- Localization audit: all 65 English keys match the Spanish dictionary and interpolation placeholders; 30 literal translation calls resolve. Reviewed all seven English game titles/descriptions and workout instructions. Remaining accented Spanish strings in TypeScript/CSS are comments.
- Browser: verified the English startup instructions, Enable camera, Full screen, Mute music, and the expected English error `Could not open the camera: Requested device not found`. The game menu is camera-gated, so its layout and in-game screens were reviewed in source, not visually verified during play.
- Offline: production PWA precaches 31 entries (about 12.5 MiB). Checked local model JSON plus all three weight shards, three MP3s and music manifest, fonts, JS and CSS. The English startup page reloaded successfully with the local HTTP server stopped. This verifies the cached application shell; offline pose inference and music playback during a live game remain unverified.
- Added `install.bat` (pinned package manager, locked install, tests, build) and `launch.bat` (local production server and browser, no install or network needed). Both work from outside the repository directory; failure messages remain visible. README documents Windows setup and offline use.
- Non-blocking diagnostics: Vite warns about the 1.29 MB minified application bundle; Node 24/26 emit a pnpm 10 deprecation warning; npm 11 warns about pnpm-specific .npmrc keys. Node 22 LTS remains the recommended classroom runtime.
- No cloud deployment, camera recordings, new features, game removals, or main-branch changes. Baseline work stops here for review.

## Required human acceptance test

This development computer has no webcam. Camera testing has NOT passed. On a webcam-equipped classroom PC, verify camera permission/recovery, all seven games, gesture menus, two-player tracking, mirrored video, TV layout/overflow, music, and offline play with the internet disconnected. Competitive mode and an optional animated view are future requirements, not completed baseline features.

## Requirements
Windows 11, local webcam and TV, no subscriptions or internet during play, gesture menus, two students, cooperative and competitive modes, mirror and animated views. Preserve upstream MIT license and asset credits.

## Completed by ChatGPT
English dictionary with matching keys, English default, HTML and PWA metadata, README localization. Original Spanish dictionary retained. No gameplay changes.

## Original handoff: local Windows testing
Use Node 22 LTS (22.12 or later) and pnpm 10. Run pnpm install, pnpm test, pnpm build, pnpm dev. Open localhost:5173 in Chrome or Edge. Verify all seven games, menu gestures, camera permissions and two-player tracking. Record actual results; do not claim webcam testing without a human test. Check for remaining Spanish strings and layout overflow. For offline test use pnpm preview, load app once, then disconnect internet and reload. Verify local model and music. No cloud deployment.

## Future work after baseline review
After baseline works, prioritize competitive Bubble Pop with individual scores and optional animated view; preserve cooperative mode. Add tests. If deadline is at risk, ship working cooperative baseline first with teacher approval. Avoid broad refactors.

## Handoff rules
Pull latest branch before editing. Only one AI edits at a time. Commit and push changes; update this file and AI_USAGE_LOG.md. Record tests, failures, next action and commit hash. Never invent quota readings. No student recordings or uploads. Use clear floor space and voluntary participation.
