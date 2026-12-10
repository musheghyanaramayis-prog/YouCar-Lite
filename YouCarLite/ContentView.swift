import SwiftUI
import WebKit

struct ContentView: View {
    var body: some View {
        NavigationStack {
            YouTubeView()
                .navigationTitle("YouCar Lite")
                .navigationBarTitleDisplayMode(.inline)
        }
    }
}

struct YouTubeView: UIViewRepresentable {
    func makeUIView(context: Context) -> WKWebView {
        let configuration = WKWebViewConfiguration()
        configuration.allowsInlineMediaPlayback = true
        let webView = WKWebView(frame: .zero, configuration: configuration)
        webView.allowsBackForwardNavigationGestures = true
        webView.load(URLRequest(url: URL(string: "https://www.youtube.com")!))
        return webView
    }

    func updateUIView(_ uiView: WKWebView, context: Context) {}
}
