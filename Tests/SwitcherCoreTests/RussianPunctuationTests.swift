import XCTest
import SwitcherCore

final class RussianPunctuationTests: XCTestCase {
    private func detector(_ profile: RussianLayout = .pc) -> Detector {
        let detector = Detector()
        detector.russianLayout = profile
        return detector
    }

    private func type(_ text: String, into core: EngineCore) {
        for character in text { _ = core.handle(.char(character)) }
    }

    func testRussianPCCorrectionUsesPhysicalPunctuationOnlyAfterLanguageDecision() {
        for (typed, expected) in [("ghbdtn?", "привет,"), ("Lf?", "Да,"),
                                  ("GHBDTN?!", "ПРИВЕТ,!"), ("ghbdtn&", "привет?"),
                                  ("ghbdtn$", "привет;"), ("ghbdtn^", "привет:"),
                                  ("ghbdtn.", "привет."), ("[kt,", "хлеб"), ("yj;", "нож")] {
            let detector = detector()
            XCTAssertEqual(detector.verdict(for: typed), .ru, typed)
            XCTAssertEqual(detector.convertedText(for: typed, to: .ru), expected, typed)
        }
        // Auto deliberately retains Keyboop's semantic punctuation in RU→EN.
        let reverse = detector()
        XCTAssertEqual(reverse.verdict(for: "руддщ,"), .en)
        XCTAssertEqual(reverse.convertedText(for: "руддщ,", to: .en), "hello,")
    }

    func testCorrectWordsTechnicalTokensAndPunctuationCannotTriggerCorrection() {
        for word in ["hello?", "what?", "hello&", "привет?", "привет,", "123?", "?", "?!", "&",
                     "https://example.com?x=1", "name@example.com", "C#", "C++", "foo_bar", "a/b", "C:\\tmp",
                     "ghbdtn/", "ghbdtn@", "ghbdtn#"] {
            let detector = detector()
            XCTAssertEqual(detector.verdict(for: word), .unsure, word)
            XCTAssertEqual(detector.liveVerdict(for: word), .unsure, word)
        }
        for excluded in ["ghbdtn", "ghbdtn?", "GHBDTN"] {
            let detector = detector()
            detector.addExclusion(excluded)
            XCTAssertEqual(detector.verdict(for: "ghbdtn?"), .unsure, excluded)
            XCTAssertEqual(detector.liveVerdict(for: "ghbdtn?"), .unsure, excluded)
        }
    }

    func testDefaultAndOrdinaryRussianKeepTheirExistingQuestionMark() {
        XCTAssertEqual(Detector().convertedText(for: "ghbdtn?", to: .ru), "привет?")
        XCTAssertEqual(detector(.standard).convertedText(for: "ghbdtn?", to: .ru), "привет?")
        XCTAssertEqual(KeyMap.selectionConversion("Ghbdtn?").text, "Привет?")
    }

    func testMixedReverseAutomaticCorrectionKeepsSemanticPunctuation() {
        for (typed, expected) in [("руддo?", "hello?"), ("руддo?!", "hello?!")] {
            let detector = detector()
            XCTAssertEqual(detector.verdict(for: typed), .en, typed)
            XCTAssertEqual(detector.convertedText(for: typed, to: .en), expected, typed)
            let core = EngineCore(detector: detector, snippets: SnippetStore())
            type(typed, into: core)
            XCTAssertEqual(core.handle(.boundary(" ")).command,
                           .replaceLast(len: typed.count, with: expected, switchTo: .en), typed)
            XCTAssertEqual(core.handle(.hotkey(.convert)).command,
                           .replaceLast(len: expected.count + 1, with: typed + " ", switchTo: .ru), typed)
        }
        XCTAssertEqual(detector().convertedText(for: "руддo,", to: .en), "hello,")
        XCTAssertEqual(KeyMap.selectionConversion("руддo?", russianLayout: .pc).text, "hello&",
                       "explicit manual conversion retains the inverse physical mapping")
    }

    func testExplicitSelectionMapsNativeSymbolPairsInBothDirections() {
        // Independent UCKeyTranslate literals: ABC/RussianWin on ANSI/ISO keys
        // 44, Shift44, Shift19/20/21/22/26/42. No production-derived expectation.
        let forward = KeyMap.selectionConversion("Ghbdtn /?@#$^&| 🙂\nTail", russianLayout: .pc)
        XCTAssertEqual(forward.language, .ru)
        XCTAssertEqual(forward.text, "Привет .,\"№;:?/ 🙂\nЕфшд")
        let reverse = KeyMap.selectionConversion("Привет .,\"№;:?/ 🙂\nЕфшд", russianLayout: .pc)
        XCTAssertEqual(reverse.language, .en)
        XCTAssertEqual(reverse.text, "Ghbdtn /?@#$^&| 🙂\nTail")
        XCTAssertEqual(KeyMap.selectionConversion("?", russianLayout: .pc).text, ",",
                       "explicit direction still follows letters, not the inverse symbol map")
        XCTAssertEqual(KeyMap.selectionConversion("hello?", russianLayout: .pc).text, "руддщ,",
                       "explicit conversion is requested even for a valid English word")
    }

    func testBoundaryKeepsSeparatorsAndUndoRestoresExactSource() {
        for separator: Character in [" ", "\n", "\t"] {
            let core = EngineCore(detector: detector(), snippets: SnippetStore())
            type("Ghbdtn?!", into: core)
            let correction = core.handle(.boundary(separator))
            XCTAssertEqual(correction.command, .replaceLast(len: 8, with: "Привет,!", switchTo: .ru))
            XCTAssertEqual(correction.expectedText, "Ghbdtn?!")
            XCTAssertEqual(correction.reinjectSeparator, separator)
            let undo = core.handle(.hotkey(.convert))
            if separator == " " {
                XCTAssertEqual(undo.command, .replaceLast(len: 9, with: "Ghbdtn?! ", switchTo: .en))
                XCTAssertEqual(undo.expectedText, "Привет,! ")
                XCTAssertEqual(core.handle(.hotkey(.convert)).command,
                               .replaceLast(len: 9, with: "Привет,! ", switchTo: .ru))
            } else { XCTAssertEqual(undo.command, .none) }
        }
    }

    func testManualOptionBeforeAndAfterBoundaryUsesSameProfile() {
        for boundary in [false, true] {
            let core = EngineCore(detector: detector(), snippets: SnippetStore(), autoSwitch: false)
            type("ghbdtn?", into: core)
            if boundary { XCTAssertEqual(core.handle(.boundary(" ")).command, .none) }
            let result = core.handle(.hotkey(.convert))
            XCTAssertEqual(result.command, .replaceLast(len: boundary ? 8 : 7,
                           with: boundary ? "привет, " : "привет,", switchTo: .ru))
            XCTAssertEqual(core.handle(.hotkey(.convert)).command,
                           .replaceLast(len: boundary ? 8 : 7,
                           with: boundary ? "ghbdtn? " : "ghbdtn?", switchTo: .en))
        }
    }

    func testLiveConversionAndBoundaryDoNotCorrectTheSameWordTwice() {
        let core = EngineCore(detector: detector(), snippets: SnippetStore())
        type("ghbdtn?", into: core)
        XCTAssertEqual(core.liveCorrection().command, .replaceLast(len: 7, with: "привет,", switchTo: .ru))
        XCTAssertEqual(core.liveCorrection().command, .none)
        XCTAssertEqual(core.handle(.boundary(" ")).command, .none)
        XCTAssertEqual(core.handle(.hotkey(.convert)).command, .replaceLast(len: 8, with: "ghbdtn? ", switchTo: .en))
        let prepared = detector()
        XCTAssertNil(prepared.liveConvertedText(for: "gthtrk.", to: .ru), "mapped letter still waits for the next key")
        XCTAssertEqual(prepared.liveConvertedText(for: "gthtrk.x", to: .ru), "переключ")
    }
}
