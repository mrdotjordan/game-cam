# AI usage log
Record actual usage shown by desktop apps; elapsed work time is not quota usage. Check before and after each session.

| Date | AI | Task | Usage before | Usage after | Status |
|---|---|---|---|---|---|
| 2026-12-14 | ChatGPT | GitHub inspection, English localization, handoff docs | Not measured | Not measured | Committed; runtime tests pending |
| 2026-12-14 | Claude Code | Reserved for local setup/testing | Not recorded | Not recorded | Not started in this workflow |
| 2026-12-14 | Codex | Reserved for feature work/debugging | Not recorded | Not recorded | Not started in this workflow |
| 2026-12-14 | Codex | Baseline Windows setup/testing on english-classroom; fixed pnpm symlink installation path; added install.bat/launch.bat and documentation | Not exposed by tools; not measured | Not exposed by tools; not measured | Source ab94aa7 pulled/current; 429 locked dependencies installed; 182 tests in 20 files and production build passed; English startup/no-device error checked; cached shell reload passed with server stopped; seven games preserved; webcam/gameplay acceptance pending; no cloud deployment or feature work |

Usage readings were not available in this session; no quota numbers or estimates are claimed. See PROJECT_STATUS.md for tool versions, failures, fixes, exact validation limits, and required human acceptance tests.

Baseline delivery commit: `246e13a2596cd5045434c3ee8519e288bb40ff8b` on `english-classroom`; this follow-up documentation commit records that reference. The final Windows installer also completed successfully with the desktop's installed Node 26.15.0 and explicitly selected pnpm 10.0.0.
