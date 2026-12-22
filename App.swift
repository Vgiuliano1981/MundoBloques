import SwiftUI
import WebKit

@main
struct JuegoApp: App {
    var body: some Scene {
        WindowGroup {
            Juego().ignoresSafeArea().statusBarHidden(true)
        }
    }
}

struct Juego: UIViewRepresentable {
    func makeUIView(context: Context) -> WKWebView {
        let web = WKWebView()
        web.scrollView.isScrollEnabled = false
        web.scrollView.contentInsetAdjustmentBehavior = .never
        if let url = Bundle.main.url(forResource: "index", withExtension: "html") {
            web.loadFileURL(url, allowingReadAccessTo: url.deletingLastPathComponent())
        }
        return web
    }

    func updateUIView(_ uiView: WKWebView, context: Context) {}
}
