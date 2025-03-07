import SwiftUI
import Intercom

struct ContentView: View {
    @State private var showErrorDialog = false

    var body: some View {
        VStack {
            Image(systemName: "globe")
                .imageScale(.large)
                .foregroundStyle(.tint)
        }
        .padding()
        .onAppear {
            checkAPIKeys()
        }
        .alert("Error", isPresented: $showErrorDialog) {
            Button("OK") {
                exit(0)
            }
        } message: {
            Text("Please update INTERCOM_API_KEY and INTERCOM_APP_ID in the code before running the app.")
        }
    }

    private func checkAPIKeys() {
        let apiKey = "INTERCOM_API_KEY"
        let appId = "INTERCOM_APP_ID"

        if apiKey == "INTERCOM_API_KEY" || appId == "INTERCOM_APP_ID" {
            showErrorDialog = true
        } else {
            Intercom.setApiKey(apiKey, forAppId: appId)
            Intercom.setLauncherVisible(true)
            Intercom.loginUnidentifiedUser()
        }
    }
}

#Preview {
    ContentView()
}
