# G36 / T41 — Russian PC punctuation, Next 1.5.4

## Scope and evidence limits

User showed ABC + «Русская — ПК»: Shift+/ typed while entering Russian in ABC must become a comma when the word is corrected. Baseline is `5062997a29c00d291a6507272f7d50b6ee2c16a6` (Next 1.5.3). Product changes belong only to Next. The root orchestrates metadata/release; executor implements; independent Spec and Standards agents review.

Native fixtures use production EventTap, KeyTranslator, Engine and Typist with owned NSTextView and isolated system boundaries/final post. They establish behavior and event ordering in that fixture, not physical keyboard delivery in every application. No private UI, clipboard, microphone or TCC changes are part of these tests. Actual user acceptance for this punctuation change is pending.

## Independent expectations

Read-only TIS/UCKeyTranslate for actual keyboard type 91 verifies eight ABC → RussianWin symbol pairs: `/→.`, `?→,`, `@→"`, `#→№`, `$→;`, `^→:`, `&→?`, `|→/`. Actual source data SHA256: ABC `464baf9b5025c0e060e45b1ceeafe45307e8be4c7a518d1bf4606edfecd98545`; RussianWin `94dfa9de2f2e3ea41b62b098258dca13595e40a3c6e73019da55da9a933063cb`. No letter map expansion. Technical-token guards and language thresholds are unchanged.

## First candidate and review findings

Baseline/native raw physical `ghbdtn?` was observed before Space; baseline fails the comma assertion, first candidate yields `привет, ` with caret 8. Identical baseline/initial-green main fixture SHA256 `677b98a6910bf9b625837bdec0cde7c2cc86ea58550b26da53290d6eea039730`. Evidence is under `audit/russian-pc-punctuation/v1/`.

Actual Linux XCTest passed 117 tests, 0 failures (7 new punctuation methods), on an isolated source copy. V1 frozen manifest covered 112 files, SHA256 `227a40d188c557ebd1a6e41c7fbb112002f4c864159a936d5836f8f908db8199`. Native matrix, Option/default/repair regressions, insertion adapter and delayed-selection checks passed; full speech-enabled app and mounted DMG built. V1 was neither installed nor published.

Both independent reviewers requested the same P2 correction: with sources `[ABC, ordinary Russian, RussianWin]`, an own PC→ABC switch changed the chosen profile and incorrectly erased fresh undo. Independent owned native reproduction proves it. A separate live-flight test also failed with `привет? ` when Shift+/ + Space arrived during replacement. These findings reopened the freeze; the spec records the narrow allowed fixes. V1 approval/build do not approve the subsequent revision.

## Final revision

Final V3 code, independent reviews, Linux118/0, native regressions and package checks passed. See final validation below. Release/install and user acceptance are recorded separately.

V2: source manifest112 files SHA66755ed6af460b4be3a31f0065fa4b52816637a5d5156c0339cb53ea3e7e8008. Multi-RU own-switch undo and seven queued-punctuation modes passed; exact queued RED/GREEN main fixture SHA bf018a83c5edeb7a8507bd3b1a551b4ee144d4199390aac90ed4079360467e34 proves привет? → привет,. Adapter/delayed selection and full speech build/mounted23-fileDMG passed. No installation/publication. Spec review independently found mixed-script reverse-auto punctuation regression (руддo?→hello&), reopening the freeze. Standards also requested proof for post-worker/pre-main-completion punctuation timing. See audit/russian-pc-punctuation/v2.

Standards independently confirmed the V2 completion gap: worker busy=false while cached source remains EN before main completion; Shift+/ and Space pass and leave привет? . Exact temporary fixture/log are archived under v2/completion-gap-red. Second V2 review therefore also requested changes.

## V3 final code and package validation

Both independent reviews APPROVE0. Frozen112-file manifest `d773c9ca0e02e9d52b27d4d5dc696dd9a99e1fd84002d633dd1c56b79d9565f6`, executor14-file manifest `eb33cf8463d9f1435f86518d3d11c02d2debd757b9f5f934100780b01419c4df`. Actual full Linux XCTest118/0 on isolated uploaded final sources. Mixed reverse test RED5 uses V2 Detector before the narrow fix (SHA7532727a60f0914d95313ae59307631221459ecdbb609cf8649476f687ad8707), not the original1.5.3; final targeted8/0 and full118/0 passed.

Native final matrix includes eight live queued modes, exact multi-source undo, external pending/queue cancellation, ordinary Russian/English/technical guards, auto/manual/selection. Independent completion-gap driver is byte-identical RED→GREEN SHA `fbb7adab3551223f31ce5f25789917375cb9de5bbb535b05203216664fe676cf`; corrected final text is привет, with both keys suppressed/replayed. Adapter and delayed-selection runs remain exact V2 Typist source; no Typist change in V3.

Final full speech-enabled release build and mounted DMG pass deep/strict signature and all23 bundled files/symlinks comparison. 55 build inputs match reviewed Sources and Package files plus VERSION1.5.4; build-input SHA `bb4ca0086d14531c47ecff8584d5ff1c767a1d1150fa73ad19620f324f78dca5`. Binary SHA `d968c163bfec1601e7a128086c556f74a32de128c30929319c0348bda48211c4`; DMG SHA `defe586aff16beb400ca7635a4892d71b2b10267ce9ccef1744d7028786d436e`. Final broad Next regression runner exited0: default, all repair modes, RussianWin Option/caret pass; log SHA `ebe5c2ef0846fa4dc40ecd06f2695106140115ec32aa37066c298b7c10c66442`. All14 executor freeze hashes remain unchanged. Installation/publication status follows separately.

Linux transferred archive SHA256 `12d0926584286833e3ecfa798103777c4ae4c7df582ffcff432f05c23a87ce96` matched locally and on the isolated server. No stable app/repository/archive changes.

## Release and installation

Code commit `6b680f5a31f6d59773a2824e5a3eba1343a1a84d`. Next1.5.4 installed at /Applications/MacLayoutSwitcherNext.app, exact23-file bundle verified and deep/strict signed. Old PID5370 stopped; new PID79793 observed. Backup1.5.3: `/Applications/.MacLayoutSwitcherNext-T41-yxbjb90v/previous.app`. No settings/TCC forcing or stable application changes.

Code published to Next main and separate archive; rawVERSION1.5.4, public main, archiveSHA `6076dce04838a0222f1e56d13264f6409f4d4945a974bada4e15adae4ddfdbb2`, PAX commit and all738 Git blobs/modes verified. Final metadata commit/archive verification is saved in workspace outputs to avoid a self-referential hash. One physical ABC ghbdtn + Shift+/ + Space question is pending; no hardware or all-app acceptance claimed.

## Permission follow-up after installation

User enabled permissions but saw onboarding. Process80733 actually ran old1.5.3 from the runnable rollback bundle. Archived/verified all four Next rollback bundles to ZIPs outside Applications, unregistered/removed duplicates, then force-registered/launched correct1.5.4. PID80896 has an enabled active session tap (keyboardDown/up), confirmed through content-free CGGetEventTapList. No product code, TCC database or user settings edits. Actual reason the old backup was launched is not established; runnable duplicate backups are now removed. Runtime/rollback receipts are in workspace outputs. Physical punctuation acceptance remains pending. Future backups must be verified ZIPs, not runnable app copies under Applications.
