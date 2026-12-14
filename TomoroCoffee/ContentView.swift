import SwiftUI

struct ContentView: View {
    private let appURL = URL(string: "https://h5-app.tomoro-coffee.id/")!

    @State private var isLoading = true
    @State private var errorMessage: String?
    @State private var reloadTrigger = UUID()

    var body: some View {
        ZStack(alignment: .top) {
            WebView(
                url: appURL,
                isLoading: $isLoading,
                errorMessage: $errorMessage,
                reloadTrigger: reloadTrigger
            )
            .ignoresSafeArea(.container, edges: .bottom)

            if isLoading {
                ProgressView()
                    .progressViewStyle(.linear)
                    .tint(.accentColor)
            }

            if let errorMessage = errorMessage {
                VStack(spacing: 16) {
                    Image(systemName: "wifi.exclamationmark")
                        .font(.system(size: 44))
                        .foregroundColor(.accentColor)

                    Text("Gagal memuat Tomoro Coffee")
                        .font(.headline)

                    Text(errorMessage)
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 24)

                    Button("Coba Lagi") {
                        self.errorMessage = nil
                        self.reloadTrigger = UUID()
                    }
                    .buttonStyle(.borderedProminent)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .background(Color(UIColor.systemBackground))
            }
        }
    }
}
