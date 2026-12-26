import SwiftUI
import WebKit

struct ContentView: View {
    @State private var showMenu = true
    @State private var opacity = 0.85

    var body: some View {
        ZStack(alignment: .topTrailing) {
            PBWebView()
                .ignoresSafeArea()

            VStack(alignment: .trailing, spacing: 12) {
                Button {
                    showMenu.toggle()
                } label: {
                    Image(systemName: "slider.horizontal.3")
                        .font(.title2)
                        .foregroundColor(.white)
                        .padding(14)
                        .background(Color.black.opacity(0.8))
                        .clipShape(Circle())
                }

                if showMenu {
                    VStack(alignment: .leading, spacing: 14) {
                        Text("PBMVVIPCHEAT")
                            .font(.headline)
                            .foregroundColor(.white)

                        Text("Panel Opacity")
                            .foregroundColor(.white)

                        Slider(value: $opacity, in: 0.2...1.0)

                        Button("Hide Menu") {
                            showMenu = false
                        }
                        .foregroundColor(.white)
                    }
                    .padding()
                    .frame(width: 220)
                    .background(Color.black.opacity(opacity))
                    .clipShape(RoundedRectangle(cornerRadius: 16))
                }
            }
            .padding(.top, 55)
            .padding(.trailing, 12)
        }
    }
}

struct PBWebView: UIViewRepresentable {
    func makeUIView(context: Context) -> WKWebView {
        let webView = WKWebView()
        webView.allowsBackForwardNavigationGestures = true

        if let url = URL(string: "https://pbmobile.ch") {
            webView.load(URLRequest(url: url))
        }

        return webView
    }

    func updateUIView(_ uiView: WKWebView, context: Context) {}
}
