# Манифест требований

Источник: `2026-08-29-brief.md`. Строку из этого списка может снять **только пользователь**.

| ID | Из брифа (дословно) | Статус | Основание | Где |
|----|---------------------|--------|-----------|-----|
| R01 | «Посмотри две программы для mac carambra switcher и punto switcher» | done | исследование выполнено (агент, web); сводка в spec «Решение» | spec «Решение» → T05 (README-сравнение) |
| R02 | «давай напишем свой аналог» | done | — | spec целиком → T01–T05 |
| R03 | «для mac» | done | у пользователя Mac; сборка — у него на Mac | spec «Решения» → T01, T03, T05 |
| R04i | *(подразумевается)* ядро аналога — автоматическое определение и исправление текста, набранного не в той раскладке (как в Punto/Caramba) | done | пользователь: «Авто + горячая клавиша» | spec истории 2–5 → T02, T04 |
| R05i | *(подразумевается)* ручное исправление по горячей клавише (последнее слово / выделение) — вторая базовая функция обеих программ | done | пользователь: «Авто + горячая клавиша» (включая откат исправления) | spec история 6 → T04 |
| R06i | *(подразумевается)* работает системно, в любом приложении (обе программы — системные утилиты) | done | подтверждено выбором режима «авто» | spec истории 7–8 → T03, T05 |
| R07i | *(подразумевается)* программу нужно собрать и установить на Mac пользователя — сборка идёт на Linux-сервере, macOS-машины для тестов у агента нет | done | ASSUMPTION — принято за пользователя: поставка исходниками + сборка одной командой на Mac; онлайн-проверка на Mac — за пользователем | spec истории 9–10 → T01, T05 |
| G01 | «Автозамена/шаблоны» — пользовательские сокращения, разворачивающиеся в текст (выбрано на брифинге) | done | — | spec история 11 → T01, T04 |
| G02 | «Звуки клавиш» — озвучка нажатий как в Punto (выбрано на брифинге) | done | — | spec история 12 → T05 |
| G03 | «если я отменяю одну и ту же замену несколько раз, то ты ее автоматически добавляешь в исключение» | done | переопределяет R04i.3: исключать не с первого отката, а по достижении порога (дефолт 3, в config.json) | spec история 14 → T06 |
| G04 | «сделай программы как подноценное приложение в виде dmg файла» | done | .dmg-дистрибутив: .app + ярлык на /Applications, установка перетаскиванием; без нотаризации (нет Apple Developer ID) первый запуск — правый клик → Открыть | spec история 15 → T07 |
| G05 | «давай сделаем настройку горячих клавиш» | done | настраиваемые: клавиша конвертации/отката (сейчас Option) + клавиша вкл/выкл авто; выбор — окно-рекордер «нажми клавишу»; сопоставление в тестируемом ядре | spec история 16 → T08 |
| G06 | «Давай добавим автозапуск после перезагрузки мак» | done | login item через SMAppService (macOS 13+); тумблер «Запускать при входе» в меню-баре, дефолт выкл; состояние в config.json | spec история 17 → T09 |
| G07 | «нарисуй иконку для приложения в виде пальца похоже на пальцы микимауса с поднятым среднем пальцем» | dropped | пользователь: «Нет, давай сделаем утку в профиль» — рисунок заменён; инфраструктура icns (T10) остаётся и служит G08 | — |
| G08 | «давай сделаем утку в профиль» (иконка приложения) | done | SVG утки рисует оркестратор, превью пользователю; icns через инфраструктуру T10 | spec история 18 → T11 |
| G09 | «чтобы иконка в трее показывала текущую раскладку» | done | статус-итем меню-бара показывает RU/EN по текущему источнику ввода; обновление по системному уведомлению о смене раскладки | spec история 19 → T11 |
| G10 | «Убери на каждое нажатие, оставь только на исправление» | done | сужает G02: клик клавиш убрать, звук исправления/отката остаётся, тумблер «Звуки» управляет ими | → T12 |
| G11 | «через git сделаем автоматическое обновление в приложении при появлении новых версий» | done | репо открыто (public); проверка версии по raw VERSION с GitHub, раз в сутки + пункт меню; при новой версии алерт → по клику скачать исходники, пересобрать, заменить .app, перезапустить | → T13 |
| G12 | «я набрал обновиться и нажал enter, а замена произошла позже» | done | активный EventTap: разделитель (Enter/пробел/таб) перехватывается ДО доставки; если слово надо исправить — разделитель подавляется, слово перепечатывается, затем разделитель отправляется синтетически; переигровка ADR 0004 | → T14 |
| G13 | «он не правит например "Как" "ты" "и" и т.д. очень много слов он не правит» | done | словарь частотных коротких слов RU/EN в Detector + языковая инерция (контекст предыдущего слова); порог «<3 букв → unsure» заменяется словарным правилом; 0 ложных на валидных EN/RU коротких | → T15 |
| G14 | «Я хочу добавить функционал speech to text по нажатия горячий клавиши типа как у приложения whisper через модель GigaAM v3» | done | пользователь выбрал локальное распознавание на Mac, офлайн после загрузки модели; настраиваемый хоткей, запись с микрофона, вставка в поле ввода | speech-spec.md → T16–T17 |
| G15 | «я писал просто ozon» — не добавлять чужой текст и не переносить буфер между полями; «не исправляет И и я» | done | дополнение 2026-10-07 | input-repair-spec.md → T18 |
| G16 | «постоянно просит скачать модель, можно сделать чтобы она ставилась автоматически» | done | дополнение 2026-10-07 | input-repair-spec.md → T19 |
| G17 | «выделить текст, нажать сочетания клавиш и он бы автоматически конвентировался в нужную раскладку» | done | дополнение 2026-10-07 | input-repair-spec.md → T20 |
| G18 | «подумай какие замены еще надо добавить, чтобы я не отлавливал их сам руками» | done | системный аудит коротких/частых слов, пунктуации и ложных замен | word-coverage-spec.md → T21 |
| G19 | «текст после голосового поиска не вставляется» | done | скриншот отказа вставки и пустого fallback в Codex; установленная1.4.1 | dictation-insertion-spec.md → T22 |
| G20 | «по кнопке option … не сменил раскладку» | done | отказ ручного исправления и автоматической замены в редакторе | keyboard-runtime-spec.md → T23 |
| G21 | «вместо замены просто стирается заменяемое слово и все» | done | автоматический Space/Enter: доказанная autorepeat race исправлена; исходник/замена сохраняются при отказе; native/core95 и два независимых ревью PASS; физическая приёмка1.4.4 FAILED; продолжениеG22 | deletion-repair-spec.md / deletion-repair-qa.md → T24 |
| G22 | «Посмотри послежнюю запись экрана» / «ну что?» — срфе исчезает без chat в уже запущенной1.4.4 | done | delayedselectionACK baselineRED/finalGREEN; 1.4.5 boundedconfirmation/queuehold, native/Linux95 и два ревью PASS; actualSpaceGREEN в двухownedCodexполях; manualEnter/Shift и maincomposer/allapps неприняты | live-insertion-spec.md / live-insertion-qa.md → T25 |
| G23 | «голосом набрал команду, но вставилось лишь первая половина» | done | 1.4.6: exactsnapshot notifications + bounded in-flight history + postwait recheck; 15nativegroups/bothreviews/LINUX95/DMG/publicarchive verified. ActualCodexspeech manualhandoff pending | dictation-completion-spec.md / dictation-completion-qa.md → T26 |
| G24 | «Опять сам не меняет, когда уже починим?» | in-ticket | Safari Full name: шднф→ilya detected, source remains, recovery;1.4.6 installed. Actual browser replacement investigation/repair, no dictionary expansion | safari-replacement-spec.md / safari-replacement-qa.md → T27 |
| G25 | «нажимаю Option чтобы конвертировать неправильно набранный текст, но вылезает опять это окно» | in-ticket | реальный отказ до замены в Codex1.4.7; не маскировать уведомление | option-capture-spec.md → T28 |
| G26 | «проверь заново все приложение и поправь… одни и теже проблемы» | in-ticket |1.4.8 actual userFAILED ghbdtn/Option unavailableField; comprehensive audit and system-boundary repair | reliability-spec.md → T29–T31; proven focus/input/update defects |
| G27 | Обработать AX noValue при физическом Option после 1.4.9 | done | 1.4.10: scoped Chromium preparation, RED13→GREEN77, two reviews, installed/published; user confirmed physical Option + Space in Codex on 25.10 | no-value-focus-spec.md / no-value-focus-qa.md → T32 |
| G28 | «почему опять ошибка?» в приложении Битрикс24 | done | 1.4.11 installed/published: Bitrix24/Yandex identities, RED24→GREEN147, two reviews; user confirmed physical Bitrix Option зщкефд→portal on26.10 | browser-family-spec.md / browser-family-qa.md → T33 |
| G29 | «вот еще тут не распознает» — подтверждён Spotlight | done | 1.4.12 installed/published: rawRED32→GREEN199, rootEngine/fullspeech/DMG and two reviews PASS; user confirmed physical Spotlight Option ghbdtn→привет on27.10 | spotlight-focus-spec.md / spotlight-focus-qa.md → T34 |

| G30 | «сделаем форк нашего ПО»; «Отдельный репозиторий на GitHub» | done | Отдельная идентичность, настройки, обновления и DMG Next; исходный проект сохраняется; Next1.5.0: two reviews, Linux110, native/speech/DMG PASS; user confirmed Codex Space + Option on2026-11-06 | keyboop-fork-spec.md → T35 |
| G31 | «дополним наш распознование ошибок из keyboop» | done | Словари, триграммы, правила и решения на лету из закреплённого upstream с MIT notices; Next1.5.0: two reviews, Linux110, native/speech/DMG PASS; user confirmed Codex Space + Option on2026-11-06 | keyboop-fork-spec.md → T36 |
| G32 | «алгоритм замены возьмем тоже из него» | done | Backspace/Unicode по собственному буферу, отсутствие обязательного AX для набранного слова, упорядочивание ввода; Next1.5.0: two reviews, Linux110, native/speech/DMG PASS; user confirmed Codex Space + Option on2026-11-06 | keyboop-fork-spec.md → T37 |

| G33 | «почему он не исправляет в обычном окне браузера?»; «Только что набрал и нажал Option» | in-ticket | Next1.5.1 fresh Option route repaired; native/Linux110/speech/DMG and both reviews PASS; physical Safari pending | next-option-routing-spec.md → T38 |

| G34 | «Убери надпись next … иконки в трее» | done | Удалить только видимый префикс Next; язык/пауза/диктовка сохранены | tray-label-spec.md → T39 |

| G35 | «Опять ошибка… починить это везде…» | in-ticket | Next1.5.3 fix/reviews/release done; physical Safari selected мзт→vpn accepted; exact Codex palette pending | replacement-compatibility-spec.md → T40 |

| G36 | «у меня клавитура русская это русская ПК… shift и знак вопроса… меняешь на ? вместо ,» | in-ticket | Учитывать пунктуацию выбранной «Русской — ПК» при исправлении; сохранять английские вопросы и прежние гарантии ввода | russian-pc-punctuation-spec.md → T41; 1.5.4 installed/published, physical acceptance pending |
