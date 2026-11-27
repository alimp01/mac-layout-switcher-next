# T41 — Пунктуация выбранной «Русской — ПК»

**What to build:** при исправлении русского текста, набранного в ABC, Shift+/ даёт запятую и остальные проверенные знаки следуют «Русской — ПК»; auto/Option/selection согласованы без порчи английского текста.
**Blocked by:** None — can start immediately.
**Status:** code-reviewed and validated — release/install and physical acceptance pending

- [x] Meaningful baseline RED → final GREEN для ghbdtn? → привет, в профиле Русская — ПК.
- [x] Реальный TIS профиль подаётся в исправление вне tap; ordinary Russian/default сохраняет своё поведение.
- [x] Проверены остальные отличающиеся пунктуационные клавиши по независимым системным данным.
- [x] Auto/boundary/live/Option/selection/undo согласованы; EN questions, technical tokens, exclusions и punctuation-only защищены.
- [x] Native production event/engine tests и Linux XCTest проходят, точные hashes/logs сохранены.
- [ ] Spec и Standards review approved; полная сборка/DMG/публикация/установка Next и честная ручная приёмка записаны root.

Spec: russian-pc-punctuation-spec.md. Executor читает implement/TDD, редактирует только необходимые code/tests; root ведёт metadata, VERSION, git и release.
