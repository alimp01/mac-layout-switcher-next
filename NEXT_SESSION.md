# Next1.5.4 permission follow-up — 2026-11-27

User enabled both permissions but onboarding remained. Actual process80733 was running old1.5.3 from /Applications/.MacLayoutSwitcherNext-T41-yxbjb90v/previous.app. Stopped it. All four root-created Next rollback bundles1.5.0–1.5.3 are now verified ZIPs under workspace outputs/russian-pc-punctuation/rollback-archives; their duplicate .app directories were removed after file/symlink equality verification and unregistered where registered. Two unregistered bundles returned lsregister -10814; current /Applications/MacLayoutSwitcherNext.app was force-registered successfully. No product/TCC/settings edits.

Correct1.5.4 is running PID80896. Content-free public CGGetEventTapList confirms its own enabled active session tap (options0, keyboardDown/up true). This establishes working capture initialization for the installed process; physical punctuation acceptance remains pending. Do not ask user to regrant permissions again based on the old screenshot. Old backup paths below are historical and no longer contain apps; use verified ZIPs.

INSTALL RULE: keep rollback backups as verified ZIP archives outside /Applications; do not leave runnable same-bundle-ID previous.app copies in hidden /Applications folders. After launch verify exact executable path, singleton process, and own enabled tap where possible, not merely a transient new PID. Never reset/edit TCC to bypass permission.

# Next 1.5.4 / G36 — 2026-11-27

«Русская — ПК» теперь учитывается при исправлении текста из ABC/US: Shift+/ ? → запятая, ещё7 отличающихся знаков проверены по native TIS. Обычная Russian, английские вопросы, technical guards/словари остаются прежними. Устранены также быстрый знак во время live replacement и до main completion, потеря undo при нескольких RU источниках, mixed reverse auto punctuation. Code6b680f5.

Оба финальных независимых ревью APPROVE0; frozen112manifest d773c9ca0e02e9d52b27d4d5dc696dd9a99e1fd84002d633dd1c56b79d9565f6. ActualLinux118/0; finalnative matrix/default/repair/Option/caret PASS; полный speech build и mounted23-fileDMG exactsource verified. Два meaningful identical RED→GREEN punctuation fixtures плюс independent completion-gap closure. См. russian-pc-punctuation-spec/qa, T41, audit/russian-pc-punctuation.

1.5.4 опубликована и установлена; PID79793, backup1.5.3 в /Applications/.MacLayoutSwitcherNext-T41-yxbjb90v/previous.app. Code archive/rawVERSION/main/PAX/all738 blobs verified; финальный metadata archive receipt — в workspace outputs/russian-pc-punctuation. Физическая проверка пока НЕ принята: задан один вопрос ABC ghbdtn + Shift+/ + Space → привет,; ждать ответа, не спрашивать заново. Запуск процесса не доказывает его TCC trust. Прежние физические G33/G35 случаи остаются открытыми. Stable app/repo/archive не менять. Root только metadata/release; продукт/тесты через executor и два ревью.

# Next 1.5.3 / G35 — 2026-11-10

Общие отказы выбранного/старого текста и editable ComboBox исправлены, code 8a8907a. Два финальных независимых ревью APPROVE0; manifest 109 файлов 91e702f8767fd0b6bc604b48fe88c275e9eb0c404c4f7498dd98444f183b5337. Pristine WebCore baseline→final: «🙂 кмсф tail»→«🙂 rvca tail», ровно одна запись и правильный caret. Linux110/0, native targeted checks, полный speech build и mounted DMG23files PASS. См. replacement-compatibility-qa.md: полный старый прогон и финальные targeted проверки имеют разный явно записанный provenance.

1.5.3 опубликована, установлена и запущена; после CUA-тестов восстановлены Option/autoSwitch, PID80333. Пользователь подтвердил физическую Option в Safari ya.ru: выделенное «мзт» → «vpn», ответ «Получилось vpn». Тестовая вкладка после ответа уже закрыта пользователем: независимого AX-after нет. Реальная палитра Codex и G33 fresh Safari без выделения НЕ приняты; G35/T40 пока открыт для Codex.

Начальный запрет Safari automatic access review снят явным разрешением пользователя. CUA F12 и CtrlShiftK не дали наблюдаемого результата; доставка/dispatch неизвестны. Оба тумблера разрешений включены, но не равны проверке trust процесса. Продукт по этим неоднозначным попыткам не меняли. Не обходить прежние запреты Codex через shell/AX/CDP. CUA не умеет одиночный Alt_L; SystemUIServer getApp зависал877с, не повторять.

Исторические pending-install записи ниже заменяются текущим статусом. Stable app/repo/archive не менять. Публиковать только Next main и mac-layout-switcher-next.tar.gz. Root ведёт metadata/release; продукт и тесты пишет исполнитель.

# Next1.5.2 / G34 — 2026-11-08

User asked to remove Next from tray. Only visible title prefix removed; RU/EN/pause/dictation preserved. Both independent reviews APPROVE0; fullspeech/build and mountedDMG23files PASS. Candidate1.5.2 includes Option fix1.5.1. Release/install pending; physical Safari acceptance G33 remains pending. See tray-label-spec/qa,T39 and state. Stable app/repo/archive remain unchanged.

# Текущая работа — Next1.5.1 / G33, 2026-11-08

Исправлен маршрут Option для свежего слова при читаемом AX. Код5069c7b, два независимых ревью APPROVE0, Linux110/0, native/диктовка/fullspeech/mountedDMG пройдены. QA честно сохраняет timing-сбой старого protected-PID теста и отдельный readiness-ремонт с успешными проверками.
Следующий шаг: публикация/установка1.5.1, затем реальная проверка Safari: набрать руками «шорты кмсф» и нажать Option без выделения; ожидается «шорты rvca». Приёмка pending. См. next-option-routing-spec/qa, T38, audit/next-option-routing, state.nextOptionRoutingAudit. Предыдущие результаты Codex1.5.0 не расширять. Только Next main/archive/app, stable не трогать.

---

# Продолжение Next — отдельный форк, 2026-11-06

Актуальный репозиторий: https://github.com/alimp01/mac-layout-switcher-next .
Основа 7043925 (stable1.4.12), Keyboop fb9bdde4. Требования G30–G32,
тикеты35–37, keyboop-fork-spec.md / keyboop-fork-qa.md и ADR0014.
Читайте верхний Next override в CLAUDE.md и fork/release/manualAcceptance
в .autopilot/state.js. Они важнее исторической памяти ниже.

Приложение MacLayoutSwitcherNext.app / space.alimp.maclayoutswitcher.next;
отдельные настройки, модель и обновления. Публиковать только в Next main
и mac-layout-switcher-next.tar.gz; стабильные main/archive/app не менять.
Root ведёт /autopilot и релиз, код пишет исполнитель с двумя независимыми ревью.

Новый buffered Backspace/Unicode путь не требует AX для свежего набранного
слова; выделенный/старый текст и диктовка сохраняют AX-проверки. События
отправлены не означает подтверждённое чтением изменение поля. Реальная
аппаратная приёмка Next выполнена06.11.2026 только для ghbdtn+Space и
ghbdtn+Option в Codex: пользователь подтвердил «Оба раза получилось «привет»».
Next установлен, старая версия закрыта. Другие случаи не приняты; успешные
старые проверки stable не расширяют этот результат.

---

# Историческая передача родительского проекта

# Продолжение работы — Mac Layout Switcher

Проект: аналог Punto/Caramba для macOS, SwiftPM, ядро SwitcherCore без платформенных зависимостей.
GitHub: https://github.com/alimp01/mac-layout-switcher

Сначала прочитай `CLAUDE.md`, `.autopilot/state.js`, затем manifest и актуальные тикеты в `.autopilot/2026-08-29-mac-layout-switcher/`. Они определяют состояние ревью и релиза; VERSION сам по себе не доказывает публикацию.

## G25: Option, кандидат исправления (23.10.2026)

- Пользователь: курсор в конце без выделения, Option не меняет слово и
  показывает общий unavailable notice; проблема есть и в других приложениях.
  Разрешения в настройках включены, но собственный AX trust процесса этим
  не доказан. Реальная причина постоянного отказа пока не установлена.
- Production EventTap → KeyTranslator → Engine → SelectionConverter/Target
  на собственных невидимых NSTextView воспроизвёл отказ свежего поля при
  устаревшем кеше предыдущего. Снимок текущего поля теперь принимается с
  отменой старых permits/undo; sampler не перезаписывает ожидающий захват.
  Ввод, клик, смена поля/PID/каретки по-прежнему отменяют операцию.
- Второй RED: изменение контекста перед словом во время AX-чтения не отменяло
  Option. Полный снимок теперь проверяется до записи для fallback, выделения
  и штатного буферного слова/undo. Уведомление различает trust/secure/field/
  range/text/changed без текстового лога. Bootstrap допускает замену
  не редактируемого wrapper на поле, но не переход между двумя полями.
- `MLS_OPTION_ONLY=1 bash tools/test-keyboard-engine.sh` запускает Option
  случаи; обычный runner также запускает прежние autorepeat/recovery случаи.
  `MLS_ENGINE_SOURCE_ROOT=/path/to/baseline` подставляет всю production-базу.
  Sandbox: задавать CLANG_MODULE_CACHE_PATH и SWIFT_MODULECACHE_PATH в /tmp.
- Это локальные AppKit/system-boundary проверки, не физическая приёмка
  Codex/всех приложений. CUA запретил com.openai.codex; обход через AX, shell,
  CDP или другой инструмент запрещён. Проверка реального редактора — вручную
  пользователем. Root ведёт финальные ревью, release и статус в G25 spec/QA.

## G24: замена в Safari, кандидат исправления (12.10.2026)

- Пользовательская запись установленной 1.4.6: Safari Full name сохраняет
  `шднф`, панель предлагает `ilya`; ранее аналогично `пфьуищн` → `gameboy`.
  Запись не устанавливает точную клавишу или внутренний этап отказа.
- Собственный невидимый системный WebView воспроизводит конкретный дефект:
  AXSelectedText и AXSelectedTextRange объявлены settable, range применяется,
  setter текста оставляет источник. Native Unicode → NSEvent в том же
  WebHTMLView даёт полный результат и правильную каретку. Это не приватный
  Safari AX и не WindowServer; TCC/clipboard/микрофон не используются.
- Минимальное изменение в SystemDictationAccessibility выбирает существующий
  проверяемый Unicode-маршрут для точных bundle ID Safari/Technology Preview
  до любой записи. Source/range/value/focus/permit проверки, bounded readback,
  no-retry и recovery остаются прежними. Словари не менялись.
- `tools/test-keyboard-webkit.sh` сохраняет исходники, compiled seam, SHA256
  и лог. `MLS_WEBKIT_BASE_REF=ef8be979 bash tools/test-keyboard-webkit.sh`
  оставляет `шднф` (RED); кандидат даёт `ilya ` один раз (GREEN).
  Дополнительно Option word/selection, emoji/tail, rapid input, gameboy перед
  Enter/ShiftEnter/Tab, readonly, отмена, чужой prefix/focus, partial/no-op
  recovery и общий путь диктовки. Используется реальный deprecated WebView
  для доступа к WebCore в своём процессе; WKWebView/Safari remote AX и
  аппаратная доставка этим тестом не подтверждаются.
- Root ведёт фактическую Safari-приёмку, оба финальных ревью, native/Linux,
  VERSION/DMG/публикацию в `.autopilot/state.js` и `safari-replacement-qa.md`.
  Этот раздел не подтверждает завершение релиза или пользовательскую приёмку.

## G23 / 1.4.6: исправление диктовки, финальный код одобрен (10.10.2026)

- На установленной 1.4.5 пользователь получил только `Давай проверим,` при
  полном распознанном результате `Давай проверим, работает ли вставка.`.
  Это отдельная ошибка диктовки; аппаратный Space G22 её не проверяет.
- Тот же `tools/test-dictation-completion.sh` на базе `438c8be` дал literal
  RED: `Давай проверим, `, одна порция, каретка 16, fallback unconfirmed.
  Повторное собственное AX selection notification отменяло permit, который
  ожидал ровно одно уведомление на порцию. Факт таких уведомлений в реальном
  Codex пока не доказан.
- Реализация 1.4.6 проверяет уведомления по точному полю/значению/диапазону текущей
  записи. Раздельная публикация value/caret ожидается ограниченно только для
  известных состояний этой записи; после подтверждения новые проверки используют
  итоговое состояние. Physical input/focus и замеченное чужое изменение
  отменяют право вставки навсегда. Запись не повторяется; полный результат
  при неопределённости остаётся в прежней selectable recovery панели.
- Новый runner дал GREEN полного текста/каретки, Unicode и абзацев, замены
  выделения с сохранением соседей, duplicate/coalesced/late уведомлений,
  delayed value/caret, sticky cancellation и no-op/partial без retry.
  Оба независимых ревью нашли гонку первого кандидата: уже прочитанное чужое
  AX-состояние терялось при confirmWrite. Новый immutable snapshot устраняет
  это: сохранённые foreign value/range дают sticky cancel, старый/новый
  собственный снимок через границу порций даёт полную once-only вставку.
  `notification-race.swift` сохраняет независимое воспроизведение Standards;
  completion runner автоматически запускает четыре конкурентных случая.
  Следующее Spec-ревью воспроизвело усечение длинной фразы: callback начал
  чтение на порции 1, сохранил собственный снимок порции 2, завершился на 4.
  Теперь известные состояния сохраняются только на время активного чтения AX;
  список ограничен 16 наборами, при заполнении worker ждёт до 0,6 с. Ввод/
  focus отменяет ожидание сразу; конец чтения/отмена очищает список. Новые
  multi-own регрессии дают полный результат 108/432 UTF16, bounded refusal
  при зависшем AX, отмену во время ожидания и отказ по чужому восстановлению
  старого значения после окончания чтения. Все включены в обычный runner.
  После ожидания повторно проверяются точное поле, значение, каретка и permit
  перед отправкой следующей порции. Чужое значение/каретка, другое поле или
  Secure Input во время ожидания дают sticky cancel без следующей записи.
  Финальный completion runner включает 15 групп; все прошли у исполнителя и root.
  Production CGEvent сериализуется и интерпретируется собственным NSTextView;
  финальный системный post подменён, микрофон/TCC/чужие поля не используются.
- Два независимых финальных ревью Spec/Standards одобрили код без blockers,
  Target SHA256 `cf3d4d6e29672b1c9601e0cd4234c9253ee94d3214d45f428a65f9429d351c41`.
  Актуальный статус проверок native/Linux, упаковки, установки и публикации
  1.4.6 ведёт root в `.autopilot/state.js` и
  `.autopilot/2026-08-29-mac-layout-switcher/dictation-completion-qa.md`.
  Ручная диктовка в собственном поле Codex ожидает приёмки; harness не
  подтверждает живую UI-доставку или универсальную совместимость.

## G22 / 1.4.5: опубликована, аппаратный Space подтверждён (10.10.2026)

- После установленной 1.4.4 пользователь подтвердил удаление в Codex.
  Аппаратный ввод в собственном нативном NSTextView исправился `срфе` →
  `chat `; ввод в собственном поле Codex IAB воспроизвёл удаление. Лог
  зафиксировал неверное слово до разделителя, затем выделение 0/4 и обычный
  Space без autorepeat, заменивший выделение на один пробел. Unicode-вставки
  `chat` в логе нет. Ввод CUA по PID при frontmost Codex не считался аппаратной
  проверкой. Пустой сниппет и выключенные разрешения исключены узкими проверками.
- Target раньше возвращал `.untouched`, если ACK AXSelection ещё не изменил
  readback каретки. Теперь выбранный диапазон подтверждается ограниченным
  ожиданием перед записью. Незавершённый запрос выделения/восстановления имеет
  результат `.unconfirmedSelection`; Typist удерживает весь последующий ввод
  этой очереди и сохраняет исходник, полную замену и удержанные символы.
  Подтверждённое восстановление каретки по-прежнему разрешает обычные символы.
  Уже выделенный исходник не отправляет избыточный запрос того же диапазона.
- Новый `tools/test-keyboard-selection-delay.sh` использует production
  Target/Typist/SelectionConverter и частный NSTextView с ACK-before-apply на
  AX-границе. Baseline `MLS_SELECTION_BASE_REF=c0be78e bash
  tools/test-keyboard-selection-delay.sh` даёт настоящее удаление исходника
  пробелом без recovery; исправление сохраняет источник. Проверяются Space,
  Enter/Shift+Enter/Tab, быстрый ввод, delayed selection/restoration, отмена
  до и после ACK и preselected Unicode conversion. Опциональный
  `MLS_SELECTION_CASE=preselected` запускает последний случай отдельно.
  Исходники/SHA256/run.log сохраняются в напечатанном `/tmp` snapshot.
- Два свежих независимых ревью одобрили финальный код без blockers. Linux95,
  native fullspeech release/build, подпись и смонтированный DMG, final Engine,
  selection-delay и прежние keyboard/G19 проверки PASS. Код зафиксирован
  локально в `2163e0a`; Sources после ревью не менялись.
- Установленная 1.4.5 с проверенным бинарником прошла аппаратный
  Space: пользователь набрал `срфе` в RU, затем пробел, и получил `chat ` в
  обоих собственных полях Codex IAB — contenteditable и textarea. DOM-лог
  каждого поля подтверждает исходник и каретку до разделителя, затем замену;
  результат также подтверждён пользователем. Это реальные физические клавиши
  и production доставка, отдельная от локальных headless fixtures.
- Аппаратные Enter/Shift+Enter, основной приватный composer Codex и остальные
  приложения пока не приняты. Детерминированные регрессии Enter/Shift+Enter
  проходят, но не заменяют эту ручную проверку.
- 1.4.5 опубликована: root проверил main `5f6606fd`, публичный VERSION и
  архив SHA256 `cfc49ec37a0b1558a805431cfd9205d44c8c030139b2d493b7419e0b83ae0aa2`.
  Embedded commit и все 55 замороженных Sources/tools совпали с проверенным
  выпуском. Детальные доказательства и дальнейшая приёмка — в `.autopilot`
  state/QA.

## G21 / 1.4.4: исправление одобрено и готово к выпуску (10.10.2026)

- Пользователь уточнил: удаление происходит «во всех» приложениях при
  автоматическом исправлении после пробела/Enter. Option-проверка отменена.
- Воспроизведён конкретный путь: физический autorepeat, пришедший после
  временного выделения исходного слова, раньше попадал в early reset→invalidate
  и проходил в редактор. Настоящий NSTextView.keyDown заменял выделенное слово
  пробелом или переносом, после чего worker отменял исправление. Baseline
  EventTap→KeyTranslator→Engine дал red для AX и Unicode; источник неверной
  раскладки проверен ДО разделителя.
- Engine теперь сбрасывает только решения ядра и ставит text-edit autorepeat
  за текущей заменой, сохраняя permit. Enter/Tab сохраняют navigation route;
  команды, клик и обычная навигация отменяют старую цель. Подавленные исходные
  separator down/up принадлежат одной паре. Нативная генерация Unicode,
  postToPid, размеры порций и clipboard не менялись.
- Новый `tools/test-keyboard-engine.sh`: actual EventTap.process и unchanged
  KeyTranslator, полные production callbacks/queue/Target, свои скрытые
  NSTextView и временный Config. Проверяет Space/Enter/Shift+Enter/Tab,
  printing/Backspace/серии repeats, keyUp/markers, быстрый следующий ввод,
  outside-busy reset, command/navigation/click cancellation и uncertain
  recovery с изоляцией панели каждого case. Baseline:
  `MLS_ENGINE_BASE_REF=eb11af4 bash tools/test-keyboard-engine.sh`.
- Runner подменяет системные AX/focus/secure-input/TIS selection границы и
  только final event post. Реальный текущий RU/EN источник читается; физические
  replay keycode/flags разрешаются в NSEvent на локальной принимающей границе,
  заменяющей WindowServer. Это не аппаратная или cross-process UI-приёмка.
- Прежние CUA правильные конечные слова не доказывали замену: не было снимка
  исходника до разделителя, активная раскладка могла уже быть RU. Root снял
  этот вывод. Установленная 1.4.3 и G20 runtime проверены по metadata/symbols;
  работающий процесс один. Реальные приложения и все случаи жалобы ещё не
  приняты пользователем; новая версия не устанавливается посреди ввода.
- Protective recovery сохраняет исходник, полную замену и held input до Close;
  нет blind retry/restore, автоматического clipboard или прежних backspace loops.
  VERSION повышен до 1.4.4 по сигналу root. Spec и Standards независимо
  одобрили финальный код без blockers; frozen Engine regression, Linux95,
  native fullspeech release и прежние keyboard/G19 harnesses PASS. Исправление
  готово к выпуску, но публикация и установка пока не подтверждены. Root ведёт
  упаковку/публикацию; актуальные доказательства — в .autopilot state/QA.

## Изменения для 1.4.3 (G20, 08.10.2026)

- Keyboard Target переиспользует DictationAccessibility: bounded lazy AX bootstrap, проверяемый direct/Unicode путь, точное исходное значение/граница слова и каретка. Результат confirmed/untouched/uncertain; попытка записи не повторяется. Setter success и CGEvent.post не являются подтверждением.
- Option захватывает поле заново вне tap; выделение, затем буфер/undo, затем слово перед курсором из свежего AX snapshot. Если слова нет — RU/EN. Deferred Option отменяется при вмешательстве до начала capture. Первый bind не сбрасывает буфер; смена поля/поколения сбрасывает.
- Uncertain блокирует Enter/Tab только текущей очереди. Обычные символы после восстановленной каретки продолжаются; если осталось неизвестное выделение, ввод сохраняется в selectable/scrollable панели. RPC выбора диапазона и восстановления проверяются readback, в том числе timeout-after-apply. Исходник и граница валидируются из того же snapshot, который используется для записи.
- Cold first separator до готовности AX проходит исходным, чтобы не исправлять текст после отправки; следующий Option может восстановить слово из поля. Нет обещания атомарности AX/CG или принятой UI-доставки в Codex.
- Новый tools/test-keyboard-adapter.sh запускает реальный Target/Typist с подставленной AX/CG границей и собственным NSTextView; native build и G19 harnesses проверяются отдельно. Итоговые Linux/release/review доказательства ведёт root.

## Изменения для 1.4.2 (G19, 08.10.2026)

- Воспроизведена причина пустой панели: NSTextView/document container имели нулевую ширину. Исправлено явное sizing после Auto Layout; длинный результат выделяется и прокручивается. Production AppKit harness дал red на 1.4.1 и green после изменения.
- DictationTarget: ограниченный Electron AXManualAccessibility bootstrap, точный исходный элемент/диапазон/значение, причина отказа. Нельзя подменять отсутствующее выделение CFRange(0,0), писать полное AXValue или автоматически трогать clipboard.
- Permit создаётся при физическом удержании до async capture; ввод, клик, activation и AX-изменения аннулируют его без восстановления. Во время одной собственной записи допустимы ограниченные ожидаемые AX-уведомления; фокус и физические события всегда отменяют продолжение.
- Native AXSelectedText + readback; Chromium/Electron framework routing (включая реально установленный Codex Framework) выбирает guarded Unicode заранее, без пробной мутации. Порции подтверждаются точным value/caret, частичная/неясная доставка не повторяется, полный текст сохраняется с предупреждением. AX/CGEvent не транзакция; пределы проверки описаны README.
- `tools/test-dictation-panel.sh` и `tools/test-dictation-adapter.sh`: собственный AppKit/AX fixture, без микрофона, TCC и ввода в пользовательские поля. Фактическая приёмка установленного Codex не подтверждена. Полный Linux/native release, ревью и публикацию фиксирует root в state/QA.

## Изменения для 1.4.1 (G18, 07.10.2026)

- Общая логика для восьми однобуквенных RU-слов, 41 подтверждённое словарное дополнение, защиты файл/BBC/BRB/RFC/XML. Пороги биграмм не менялись; ShortWords сохраняет предел 1–4, длинные дополнения ограничены отдельным списком Detector.
- Реальные пары ns↔ты, jq↔ой, herb↔руки, tv↔ем, ev↔ум, ble↔иду требуют контекста. Свежие ns/jq теперь сохраняются; прежние jr/ye/tot остаются предпочтением RU.
- Безопасная грамматика: слово, опциональные вложенные круглые скобки, затем суффикс !?. `(yt!)` и некорректные/внутренние скобки не распознаются. Физическая пунктуация RU-карты не обрезается. Bare-исключение защищает обёртки; undo учит исходный токен целиком.
- WordCoverageTests содержит независимые literal пары, регистр, контекст, отрицательные примеры и EngineCore expectedText/space/Enter/Tab/undo/reset/pause. Базовый и финальный диагностические наборы с фиксированными знаменателями — `.autopilot/2026-08-29-mac-layout-switcher/audit/word-coverage/`. Это конечный набор, не оценка реальной точности.
- Targeted red/green на Linux: single-letter 12 failures → 0, lexical/collisions 446 → 0, wrappers 14 → 0. Финальные suite/build/review/release доказательства ведёт root в state/QA; не считать VERSION публикацией.

## Изменения для 1.4.0 (07.10.2026)

- Контекст ввода и отмены сбрасывается при смене поля/приложения, клике и навигации. Перед исправлением проверяется исходный текст и поле; замена одним AXSelectedText не оставляет наполовину удалённое слово. Поддержка зависит от редактируемых AX-атрибутов приложения.
- `ozon` не меняется; `b/B` и `z/Z` исправляются в `и/И` и `я/Я` без обязательного русского контекста, а `plan b` остаётся английским.
- Существующее сочетание конвертации (по умолчанию одиночный Option) сначала исправляет выделение. Регистр, пробелы, переносы, цифры и неизвестные символы сохраняются; буфер обмена и Enter не используются. Без выделения сохраняется проверенная конвертация/откат слова. Недоступное выделение не запускает старый откат; показывается объяснение. Обычная клавиша сочетания подавляется вместе с keyUp.
- Диктовка автоматически проверяет/готовит модель при первом использовании; служебный optimized_cache разрешён. Отмена/ошибка не вызывают бесконечного повторения. После загрузки или разрешения микрофон требует нового удержания сочетания.

## Проверки и ограничения

Linux-тесты: изолированная копия в `/tmp` на `claudebot-server`; Swift — `/home/claudebot/swift-toolchain/swift-6.0.3-RELEASE-ubuntu24.04/usr/bin`. На Mac доступны native debug/release build, XCTest в текущих CLT недоступен. Не переносить результат Linux-тестов или компиляции в статус успешной UI-приёмки.

Живые выделение/ввод в сторонних приложениях и микрофон без отдельного запроса не трогать. Текущий командный процесс не имеет Accessibility trust, поэтому положительная AX-приёмка на реальных полях остаётся ручной. Проверить многострочное выделение, кириллицу/латиницу/смешанный текст, смену поля/выделения во время ожидания, неподдерживаемое поле, обычное сочетание keyDown/keyUp, быстрый ввод и отмену подготовки модели.

Релизом и отдельными коммитами тикетов управляет root после двух независимых ревью. Обязательны VERSION, push и обновление публичного архива по инструкции CLAUDE.md. Ad-hoc обновления могут требовать повторных разрешений macOS. Для проверяемого DMG использовать MLS_DIST_DIR вне iCloud Documents.

Общение с Ильёй — по-русски, коротко, сначала результат. Обратимые действия выполнять самостоятельно; не просить повторное согласование уже разрешённого.
