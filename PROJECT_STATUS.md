# Classroom Motion Arcade — handoff
Deadline: Thursday, December 17, 2026.
Branch: english-classroom. Keep main unchanged until review.

## Requirements
Windows 11, local webcam and TV, no subscriptions or internet during play, gesture menus, two students, cooperative and competitive modes, mirror and animated views. Preserve upstream MIT license and asset credits.

## Completed by ChatGPT
English dictionary with matching keys, English default, HTML and PWA metadata, README localization. Original Spanish dictionary retained. No gameplay changes.

## Next: Claude Code (local Windows)
Use Node 22 LTS (22.12 or later) and pnpm 10. Run pnpm install, pnpm test, pnpm build, pnpm dev. Open localhost:5173 in Chrome or Edge. Verify all seven games, menu gestures, camera permissions and two-player tracking. Record actual results; do not claim webcam testing without a human test. Check for remaining Spanish strings and layout overflow. For offline test use pnpm preview, load app once, then disconnect internet and reload. Verify local model and music. No cloud deployment.

## Next: Codex
After baseline works, prioritize competitive Bubble Pop with individual scores and optional animated view; preserve cooperative mode. Add tests. If deadline is at risk, ship working cooperative baseline first with teacher approval. Avoid broad refactors.

## Handoff rules
Pull latest branch before editing. Only one AI edits at a time. Commit and push changes; update this file and AI_USAGE_LOG.md. Record tests, failures, next action and commit hash. Never invent quota readings. No student recordings or uploads. Use clear floor space and voluntary participation.
