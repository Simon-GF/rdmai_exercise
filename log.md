# Log

One line per session with the AI. The AI writes it, you correct it, then you commit.

| Date | Who | Which AI | Question | Files changed | Check | Still open |
|---|---|---|---|---|---|---|
| 2026-12-02 | Simon Gfrerer | Copilot SDK in VS Code | Q2: Do students pay less per rental than professionals? Plan modifications: explicitly preserve completed rentals for deleted listings; validate that joining rentals to users creates no duplicate rental IDs; omit a redundant missing-type filter; report final eligible counts separately. Results: student mean EUR 136.7 from 45 rentals; professional mean EUR 210.5 from 40 rentals; students paid EUR 73.8 less per rental. Independent verification: 28 professionals, 24 students and 8 empty types among 60 users, confirming 52 eligible users. | analysis/answer.R, outputs/answer.csv | 10 of 11 checks pass; rerun and answer pass, while PROJECT.md placeholders remain outside the permitted scope and are still open | PROJECT.md placeholders remain to be corrected separately |
