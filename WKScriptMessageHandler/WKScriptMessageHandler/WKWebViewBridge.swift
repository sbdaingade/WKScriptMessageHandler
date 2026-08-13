import SwiftUI
import WebKit

struct WebViewBridge: UIViewRepresentable {
    let fileName: String = "login"
    let onLogin: ([String: Any]) -> Void

    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }

    func makeUIView(context: Context) -> WKWebView {
        let config = WKWebViewConfiguration()
        // Register the handler "loginHandler" to match our JS
        config.userContentController.add(context.coordinator, name: "loginHandler")

        let webView = WKWebView(frame: .zero, configuration: config)
        
        // Load file from bundle
        if let url = Bundle.main.url(forResource: fileName, withExtension: "html") {
            webView.loadFileURL(url, allowingReadAccessTo: url.deletingLastPathComponent())
        }
        return webView
    }

    func updateUIView(_ uiView: WKWebView, context: Context) {}

    // Required for proper memory management
    static func dismantleUIView(_ uiView: WKWebView, coordinator: Coordinator) {
        uiView.configuration.userContentController.removeScriptMessageHandler(forName: "loginHandler")
    }

   
}
