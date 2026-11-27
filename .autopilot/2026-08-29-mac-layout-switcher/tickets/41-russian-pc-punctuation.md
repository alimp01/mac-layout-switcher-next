# T41 — Пунктуация выбранной «Русской — ПК»

**What to build:** при исправлении русского текста, набранного в ABC, Shift+/ даёт запятую и остальные проверенные знаки следуют «Русской — ПК»; auto/Option/selection согласованы без порчи английского текста.
**Blocked by:** None — can start immediately.
**Status:** implemented, reviewed, published and installed — physical punctuation acceptance pending

- [x] Meaningful baseline RED → final GREEN для ghbdtn? → привет, в профиле Русская — ПК.
- [x] Реальный TIS профиль подаётся в исправление вне tap; ordinary Russian/default сохраняет своё поведение.
- [x] Проверены остальные отличающиеся пунктуационные клавиши по независимым системным данным.
- [x] Auto/boundary/live/Option/selection/undo согласованы; EN questions, technical tokens, exclusions и punctuation-only защищены.
- [x] Native production event/engine tests и Linux XCTest проходят, точные hashes/logs сохранены.
- [x] Spec/Standards APPROVE0, полная сборка/DMG, Next main/archive и установка1.5.4 проверены root.
- [ ] Физическая проверка ABC: ghbdtn + Shift+/ + Space → привет,; вопрос задан27.11, ответ ожидается.

Spec: russian-pc-punctuation-spec.md. Executor читает implement/TDD, редактирует только необходимые code/tests; root ведёт metadata, VERSION, git и release.
