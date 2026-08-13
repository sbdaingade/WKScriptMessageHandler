//
//  WKCoordinator.swift
//  WKScriptMessageHandler
//
//  Created by Sachin Daingade on 13/08/26.
//
import WebKit

// MARK: - Coordinator (Bridge)
class Coordinator: NSObject, WKScriptMessageHandler {
    var parent: WebViewBridge

    init(_ parent: WebViewBridge) { self.parent = parent }

    func userContentController(_ userContentController: WKUserContentController, didReceive message: WKScriptMessage) {
        if message.name == "loginHandler", let data = message.body as? [String: Any] {
            parent.onLogin(data)
        }
    }
}
