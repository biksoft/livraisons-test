import SwiftUI
import WebKit

@main
struct LivraisonsApp: App {
    var body: some Scene { WindowGroup { Web() } }
}

struct Web: UIViewRepresentable {
    let home = URL(string: "https://boujara.online/apkaalix/m.php")!
    func makeCoordinator() -> Nav { Nav() }
    func makeUIView(context: Context) -> WKWebView {
        let v = WKWebView()
        v.navigationDelegate = context.coordinator
        let r = UIRefreshControl()
        r.addTarget(context.coordinator, action: #selector(Nav.reload(_:)), for: .valueChanged)
        v.scrollView.refreshControl = r
        context.coordinator.view = v
        v.load(URLRequest(url: home))
        return v
    }
    func updateUIView(_ v: WKWebView, context: Context) {}
}

final class Nav: NSObject, WKNavigationDelegate {
    weak var view: WKWebView?
    @objc func reload(_ r: UIRefreshControl) { view?.reload(); r.endRefreshing() }
    // phone links open the dialer
    func webView(_ w: WKWebView, decidePolicyFor a: WKNavigationAction, decisionHandler: @escaping (WKNavigationActionPolicy) -> Void) {
        if let u = a.request.url, u.scheme == "tel" {
            UIApplication.shared.open(u)
            decisionHandler(.cancel)
            return
        }
        decisionHandler(.allow)
    }
}
