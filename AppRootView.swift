import SwiftUI

struct AppRootView: View {

    @StateObject private var session = SessionManager()

    var body: some View {
        Group {
            if session.isLoggedIn {
                AgriRentAppView()
            } else {
                NavigationStack {
                    GetstartView()
                }
            }
        }
        .animation(.easeInOut, value: session.isLoggedIn)
        .environmentObject(session) // ✅ INJECT ONCE — ROOT LEVEL
    }
}
