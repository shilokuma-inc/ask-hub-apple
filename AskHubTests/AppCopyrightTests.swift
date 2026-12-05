@testable import AskHub
import Foundation
import Testing

/// 設定と「AskHub について」パネルに出す著作権表示
@MainActor
struct AppCopyrightTests {
    /// 年と名義は LICENSE の 1 行目と同じ
    @Test
    func noticeMatchesLicense() {
        #expect(AppCopyright.notice == "© 2026 Takumi Muraishi")
        #expect(AppCopyright.allRightsReserved == "© 2026 Takumi Muraishi. All rights reserved.")
    }

    /// 「AskHub について」パネルの表示（Info.plist の NSHumanReadableCopyright）が、設定の表示とずれていない。
    /// テストはアプリをホストにして動くので、`Bundle.main` はアプリの bundle になる
    @Test
    func infoPlistCopyrightMatchesNotice() {
        let value = Bundle.main.object(forInfoDictionaryKey: "NSHumanReadableCopyright") as? String
        #expect(value == AppCopyright.allRightsReserved)
    }
}
