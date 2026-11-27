import AppKit
import Carbon.HIToolbox
import CryptoKit
import SwitcherCore

// Read-only TIS data supplies independent expectations; no source is selected
// in macOS. All key events terminate in the harness's private NSTextView.
func testRussianPunctuation() {
    func source(_ id: String, enabled: Bool = true) -> TISInputSource {
        let properties = [kTISPropertyInputSourceID as String: id] as CFDictionary
        let sources = TISCreateInputSourceList(properties, !enabled)?.takeRetainedValue() as? [TISInputSource]
        require(sources?.first != nil, "native source available: \(id)")
        return sources!.first!
    }
    let abc = source("com.apple.keylayout.ABC")
    let pc = source("com.apple.keylayout.RussianWin")
    let ordinary = source("com.apple.keylayout.Russian", enabled: false)

    func translate(_ source: TISInputSource, code: UInt16, shift: Bool) -> String {
        let raw = TISGetInputSourceProperty(source, kTISPropertyUnicodeKeyLayoutData)!
        let data = Unmanaged<CFData>.fromOpaque(raw).takeUnretainedValue() as Data
        var dead: UInt32 = 0
        var chars = [UniChar](repeating: 0, count: 8)
        var length = 0
        let status = data.withUnsafeBytes { bytes in
            UCKeyTranslate(bytes.bindMemory(to: UCKeyboardLayout.self).baseAddress!, code,
                UInt16(kUCKeyActionDisplay), shift ? UInt32(shiftKey) >> 8 : 0,
                UInt32(LMGetKbdType()), OptionBits(kUCKeyTranslateNoDeadKeysMask), &dead, 8, &length, &chars)
        }
        require(status == noErr && length > 0, "native UCKeyTranslate succeeds")
        return String(utf16CodeUnits: chars, count: length)
    }
    for (source, name) in [(abc, "ABC"), (pc, "RussianWin")] {
        let data = Unmanaged<CFData>.fromOpaque(TISGetInputSourceProperty(source, kTISPropertyUnicodeKeyLayoutData)!).takeUnretainedValue() as Data
        print("Native punctuation source=\(name); keyboardType=\(LMGetKbdType()); uchrSHA256=\(SHA256.hash(data: data).map { String(format: "%02x", $0) }.joined())")
    }
    let pairs: [(UInt16, Bool, String, String)] = [
        (44,false,"/","."), (44,true,"?",","), (19,true,"@","\""), (20,true,"#","№"),
        (21,true,"$",";"), (22,true,"^",":"), (26,true,"&","?"), (42,true,"|","/"),
        (42,false,"\\","\\"), (18,true,"!","!"), (23,true,"%","%"), (28,true,"*","*"),
        (25,true,"(","("), (29,true,")",")"), (27,true,"_","_"), (24,true,"+","+")]
    for (code, shift, en, ru) in pairs {
        require(translate(abc, code: code, shift: shift) == en, "independent ABC literal for \(code)/\(shift)")
        require(translate(pc, code: code, shift: shift) == ru, "independent RussianWin literal for \(code)/\(shift)")
        require(KeyMap.convert(en, to: .ru, russianLayout: .pc) == ru, "manual conversion follows physical pair \(en) → \(ru)")
        require(KeyMap.convert(ru, to: .en, russianLayout: .pc) == en, "reverse explicit conversion follows physical pair")
        print("PASS native pair key=\(code) shift=\(shift): \(String(reflecting: en)) → \(String(reflecting: ru))")
    }

    // Current RU wins over first enabled RU, exactly as select()'s no-op does.
    harnessProfileSources = [abc, ordinary, pc]
    harnessProfileSource = pc
    require(LayoutSwitcher.russianLayout() == .pc, "active PC wins over earlier ordinary Russian")
    require(LayoutSwitcher.select(.ru) && CFEqual(harnessProfileSource!, pc), "active PC select is a no-op")
    harnessProfileSource = abc
    require(LayoutSwitcher.russianLayout() == .standard, "ABC destination follows first enabled Russian")
    require(LayoutSwitcher.select(.ru) && CFEqual(harnessProfileSource!, ordinary), "profile matches actual select destination")

    func preparePC() {
        harnessProfileSources = [abc, pc]
        harnessProfileSource = abc
        harnessTranslateSelectedProfile = true
        KeyTranslator.refresh()
        require(KeyTranslator.russianLayout == .pc, "profile cached outside EventTap")
    }
    func typeQuestion(_ engine: Engine) {
        typeSource(engine)
        require(physical(engine, code: 44, flags: .maskShift) == .pass, "physical question passes")
        require(currentFixture.editor.string == "ghbdtn?", "literal complete source before correction")
    }
    for (code, flags, suffix): (UInt16, CGEventFlags, String) in [(49, [], " "), (36, [], "\n"), (36, .maskShift, "\n")] {
        preparePC()
        let engine = fixture(unicode: false, chromium: true)
        typeQuestion(engine)
        require(physical(engine, code: code, flags: flags) == .suppress, "auto owns original separator")
        drain()
        require(currentFixture.editor.string == "привет," + suffix, "PC auto text and separator")
        require(currentFixture.editor.selectedRange() == NSRange(location: 8, length: 0), "PC auto caret")
        require(KeyTranslator.characters(keyCode: 44, flags: .maskShift) == ",", "own language switch uses PC data")
        let after = currentFixture.posted.count
        drain(0.15)
        require(currentFixture.posted.count == after, "no second replacement while idle")
        if code == 36 {
            require(currentFixture.boundarySnapshots.count == 1 && currentFixture.boundarySnapshots[0].2 == flags,
                    "one original Enter including Shift flags")
        } else {
            option(engine); drain()
            require(currentFixture.editor.string == "ghbdtn? ", "own ABC→PC switch preserves exact undo")
            option(engine); drain()
            require(currentFixture.editor.string == "привет, ", "manual conversion after undo keeps punctuation")
        }
        engine.stop(); drain()
    }
    print("PASS: physical auto Space/Enter/ShiftEnter, caret, undo, repeated Option")

    for boundary in [false, true] {
        preparePC()
        let engine = fixture(unicode: false, chromium: true, configure: { $0.autoSwitch = false })
        typeQuestion(engine)
        if boundary { require(physical(engine, code: 49) == .pass, "disabled auto leaves Space native") }
        option(engine); drain()
        require(currentFixture.editor.string == (boundary ? "привет, " : "привет,"), "fresh Option uses PC profile")
        require(currentFixture.axWrites == 0, "fresh conversion retains buffered transport")
        engine.stop(); drain()
    }

    preparePC()
    let live = fixture(unicode: false)
    typeSource(live)
    awaitFixture("live correction and its source switch complete before punctuation") {
        currentFixture.editor.string == "привет" && KeyTranslator.characters(keyCode: 44, flags: .maskShift) == ","
    }
    require(KeyTranslator.characters(keyCode: 44, flags: .maskShift) == ",", "live switched source before punctuation")
    let posts = currentFixture.posted.count
    require(physical(live, code: 44, flags: .maskShift) == .pass, "native PC comma after live")
    require(physical(live, code: 49) == .pass, "already corrected word needs no boundary rewrite")
    drain()
    require(currentFixture.editor.string == "привет, " && currentFixture.posted.count == posts, "live punctuation and boundary have one correction")
    live.stop(); drain()
    print("PASS: Option before/after boundary and live-before-punctuation use the selected PC source")

    for selected in [false, true] {
        preparePC()
        let engine = fixture(unicode: true, configure: { $0.autoSwitch = false })
        currentFixture.editor.string = "🙂 Ghbdtn? tail"
        currentFixture.editor.setSelectedRange(NSRange(location: selected ? 3 : 10, length: selected ? 7 : 0))
        currentFixture.unavailableField = false
        awaitFixture("preexisting AX source bound") { engine.probeFocusReady }
        option(engine); drain()
        require(currentFixture.editor.string == "🙂 Привет, tail", "selected/preexisting PC conversion preserves emoji and tail")
        require(currentFixture.editor.selectedRange() == NSRange(location: 10, length: 0), "AX conversion caret")
        require(currentFixture.axWrites > 0 && currentFixture.posted.isEmpty, "selected/preexisting text retains AX transport")
        engine.stop(); drain()
    }

    preparePC()
    let cancelled = fixture(unicode: true, configure: { $0.autoSwitch = false })
    currentFixture.editor.string = "Ghbdtn?"
    currentFixture.editor.setSelectedRange(NSRange(location: 0, length: 7))
    currentFixture.unavailableField = false
    awaitFixture("cancel fixture bound") { cancelled.probeFocusReady }
    currentFixture.valueReadHook = {
        harnessProfileSources = [abc, ordinary, pc]
        harnessProfileSource = abc
        KeyTranslator.refresh()
    }
    option(cancelled); drain()
    require(KeyTranslator.russianLayout == .standard, "new source profile refreshed outside tap")
    require(currentFixture.editor.string == "Ghbdtn?" && currentFixture.axWrites == 0 && currentFixture.posted.isEmpty,
            "profile change cancels pending selection before writing")
    cancelled.stop(); drain()
    print("PASS: selected/preexisting AX text and pending-selection profile cancellation")

    preparePC()
    let queued = fixture(unicode: false, chromium: true)
    typeQuestion(queued)
    currentFixture.physicalModifiers = .maskShift
    require(physical(queued, code: 49) == .suppress, "pending correction owns Space")
    harnessProfileSources = [abc, ordinary, pc]
    KeyTranslator.refresh()
    currentFixture.physicalModifiers = []
    drain()
    require(currentFixture.editor.string == "ghbdtn?" && currentFixture.posted.isEmpty,
            "changed profile revokes queued buffered correction before any post")
    queued.stop(); drain()

    for (letters, text): ([UInt16], String) in [([4,14,37,37,31], "hello?"), ([], "?")] {
        preparePC()
        let engine = fixture(unicode: false)
        for code in letters { require(physical(engine, code: code) == .pass, "English key passes") }
        require(physical(engine, code: 44, flags: .maskShift) == .pass, "real English question passes")
        require(currentFixture.editor.string == text, "literal English source")
        drain(0.2)
        require(physical(engine, code: 49) == .pass, "English/punctuation-only boundary passes")
        drain()
        require(currentFixture.editor.string == text + " " && currentFixture.posted.isEmpty,
                "English/punctuation-only has no replacement")
        engine.stop(); drain()
    }
    harnessProfileSource = abc
    harnessProfileSources = [abc, ordinary, pc]
    KeyTranslator.refresh()
    let standard = fixture(unicode: false, chromium: true)
    typeQuestion(standard)
    require(physical(standard, code: 49) == .suppress, "ordinary Russian correction owns Space")
    drain()
    require(currentFixture.editor.string == "привет? ", "ordinary Russian retains question")
    standard.stop(); drain()
    print("PASS: queued profile cancellation, English question, bare punctuation and ordinary Russian")
}

// Regression copied unchanged from independent Spec review.
func testMultiSourceUndo() {
    func source(_ id: String) -> TISInputSource {
        let properties = [kTISPropertyInputSourceID as String: id] as CFDictionary
        return (TISCreateInputSourceList(properties, true)!.takeRetainedValue() as! [TISInputSource]).first!
    }
    let abc = source("com.apple.keylayout.ABC")
    let ordinary = source("com.apple.keylayout.Russian")
    let pc = source("com.apple.keylayout.RussianWin")
    harnessProfileSources = [abc, ordinary, pc]
    harnessProfileSource = pc
    harnessTranslateSelectedProfile = true
    KeyTranslator.refresh()
    let engine = fixture(unicode: false, chromium: true)
    require(KeyTranslator.russianLayout == .pc, "active PC profile")
    for code: UInt16 in [4,14,37,37,31] { _ = physical(engine, code: code) }
    _ = physical(engine, code: 44, flags: .maskShift)
    require(currentFixture.editor.string == "руддщ,", "literal PC reverse input")
    require(physical(engine, code: 49) == .suppress, "auto reverse correction")
    drain()
    print("AFTER correction text=\(String(reflecting: currentFixture.editor.string)), profile=\(KeyTranslator.russianLayout)")
    require(currentFixture.editor.string == "hello, ", "corrected English with semantic punctuation")
    option(engine); drain()
    print("AFTER Option text=\(String(reflecting: currentFixture.editor.string)), profile=\(KeyTranslator.russianLayout)")
    require(currentFixture.editor.string == "руддщ, ", "own source change preserves exact undo with multiple Russian sources")
    engine.stop()
}

func testQueuedLivePunctuation() {
    func source(_ id: String) -> TISInputSource {
        let properties = [kTISPropertyInputSourceID as String: id] as CFDictionary
        return (TISCreateInputSourceList(properties, false)!.takeRetainedValue() as! [TISInputSource]).first!
    }
    let abc = source("com.apple.keylayout.ABC")
    let pc = source("com.apple.keylayout.RussianWin")
    for mode in ["posted", "completion-gap", "untouched", "interrupted", "cancelled", "allocation", "actual-RU", "boundary"] {
        harnessProfileSource = abc
        harnessProfileSources = [abc, pc]
        harnessTranslateSelectedProfile = true
        harnessPunctuationAllocationFails = mode == "allocation"
        KeyTranslator.refresh()
        let engine = fixture(unicode: false)
        let windows = Set(NSApplication.shared.windows.map(ObjectIdentifier.init))
        var injected = false
        let inject = {
            injected = true
            if mode == "actual-RU" {
                harnessProfileSource = pc
                KeyTranslator.refresh()
            }
            if mode == "boundary" { require(physical(engine, code: 49) == .suppress, "boundary queued before isolated punctuation") }
            require(physical(engine, code: mode == "actual-RU" ? 26 : 44, flags: .maskShift) == .suppress,
                    "physical question queues during live replacement")
            require(physical(engine, code: 49) == .suppress, "Space queues during live replacement")
        }
        if mode == "untouched" || mode == "cancelled" {
            // Hold the worker before its first mutation; the event tap still
            // sees the preceding ordinary letters, so the live proposal starts.
            currentFixture.physicalModifiers = .maskShift
        } else {
            currentFixture.postHook = { event in
                if mode == "completion-gap" {
                    guard !injected, event.type == .keyUp,
                          event.getIntegerValueField(.keyboardEventKeycode) == 0 else { return }
                    DispatchQueue.main.async {
                        let deadline = Date().addingTimeInterval(1)
                        while engine.probeKeyboardBusy && Date() < deadline { Thread.sleep(forTimeInterval: 0.001) }
                        require(!engine.probeKeyboardBusy && KeyTranslator.language == .en,
                                "worker idle before pending source-switch callback")
                        inject()
                    }
                    return
                }
                let wanted: Int64 = mode == "interrupted" ? 51 : 0
                guard !injected, event.type == .keyDown,
                      event.getIntegerValueField(.keyboardEventKeycode) == wanted else { return }
                inject()
                if mode == "interrupted" {
                    let click = CGEvent(mouseEventSource: nil, mouseType: .leftMouseDown, mouseCursorPosition: .zero, mouseButton: .left)!
                    _ = engine.probeEvent(click)
                }
            }
        }
        typeSource(engine)
        if mode == "untouched" || mode == "cancelled" {
            awaitFixture("live proposal queued before held punctuation") { engine.probeKeyboardBusy }
            inject()
            if mode == "cancelled" {
                let click = CGEvent(mouseEventSource: nil, mouseType: .leftMouseDown, mouseCursorPosition: .zero, mouseButton: .left)!
                _ = engine.probeEvent(click)
                currentFixture.physicalModifiers = []
            }
        }
        drain(0.7)
        require(injected, "intended live posting boundary reached for \(mode)")
        switch mode {
        case "posted", "completion-gap":
            require(currentFixture.editor.string == "привет, ", "in-flight Shift slash uses PC comma")
            require(currentFixture.posted.filter { $0.0 == .keyDown && $0.1 == 51 }.count == 6,
                    "held punctuation needs no second replacement")
            option(engine); drain()
            require(currentFixture.editor.string == "ghbdtn? ", "Core and replay agree for subsequent Option")
        case "untouched":
            require(currentFixture.editor.string == "ghbdtn? ", "untouched replacement replays original physical question")
            require(currentFixture.posted.allSatisfy { $0.1 != 51 }, "untouched failure never deletes")
        case "interrupted", "cancelled":
            require(currentFixture.editor.string == (mode == "interrupted" ? "ghbdt" : "ghbdtn"),
                    "intervention preserves remaining source without punctuation replay")
            let recovery = NSApplication.shared.windows.filter { !windows.contains(ObjectIdentifier($0)) }
                .flatMap { $0.contentView.map(viewText) ?? [] }.joined(separator: "\n")
            require(recovery.contains("?"), "recovery retains original physical question")
            require(!recovery.contains(","), "recovery does not replace original held input with speculative comma")
        case "allocation":
            require(currentFixture.editor.string == "привет? ", "failed alternative allocation replays raw input")
            option(engine); drain()
            require(currentFixture.editor.string == "ghbdtn& ", "allocation failure leaves Core consistent with raw question")
        case "actual-RU":
            require(currentFixture.editor.string == "привет? ", "actual PC Shift7 question is not mapped twice")
        default:
            require(currentFixture.editor.string == "привет ? ", "boundary retires punctuation handoff for isolated question")
        }
        currentFixture.physicalModifiers = []
        engine.stop(); drain()
        harnessPunctuationAllocationFails = false
        print("PASS: queued live punctuation \(mode)")
    }
}
