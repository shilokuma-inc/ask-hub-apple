/// このアプリの著作権表示。設定の「このアプリについて」の下と、macOS の「AskHub について」パネルに出す
enum AppCopyright {
    /// 年と名義。リポジトリの LICENSE の 1 行目と同じにする
    static let notice = "© 2026 Takumi Muraishi"

    /// 画面に出す 1 行。どの言語でも訳さない。macOS の「AskHub について」パネルの表示
    /// （pbxproj の `INFOPLIST_KEY_NSHumanReadableCopyright`）と同じにする
    static let allRightsReserved = "\(notice). All rights reserved."

    /// 表示の下に添える説明
    static let description = "このアプリのプログラム・絵・文章は、著作権で保護されています。許可なく複製・改変・再配布することはできません。"
}
