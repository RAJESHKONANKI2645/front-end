//
//  ProfileView.swift
//  Agri Connect
//

import SwiftUI

struct ProfileView: View {

    // MARK: - UI State
    @State private var isDarkModeOn: Bool = false
    @State private var showLogin = false   // Logout state

    // MARK: - Profile Data (from backend)
    @State private var fullName = ""
    @State private var email = ""
    @State private var phone = ""
    @State private var location = ""
    
    @EnvironmentObject var session: SessionManager


    var body: some View {
        NavigationStack {
            ZStack {

                // Background
                LinearGradient(
                    gradient: Gradient(colors: [
                        Color.black.opacity(0.9),
                        Color.black.opacity(0.7)
                    ]),
                    startPoint: .top,
                    endPoint: .bottom
                )
                .ignoresSafeArea()

                VStack(alignment: .leading, spacing: 20) {

                    // MARK: - Header
                    HStack {
                        Spacer()
                        Text("Profile")
                            .foregroundColor(.white)
                            .font(.system(size: 20, weight: .semibold))
                        Spacer()
                    }

                    // MARK: - Profile Info
                    HStack(spacing: 16) {
                        Circle()
                            .fill(Color.gray.opacity(0.4))
                            .frame(width: 70, height: 70)
                            .overlay(
                                Image(systemName: "person.fill")
                                    .foregroundColor(.white)
                                    .font(.system(size: 28))
                            )

                        VStack(alignment: .leading, spacing: 6) {
                            Text(fullName.isEmpty ? "—" : fullName)
                                .foregroundColor(.white)
                                .font(.system(size: 18, weight: .semibold))

                            if !location.isEmpty {
                                HStack(spacing: 6) {
                                    Image(systemName: "location.fill")
                                        .foregroundColor(.gray)
                                        .font(.system(size: 12))
                                    Text(location)
                                        .foregroundColor(.gray)
                                        .font(.system(size: 13))
                                }
                            }
                        }
                    }

                    // MARK: - Contact Details
                    VStack(alignment: .leading, spacing: 12) {
                        if !email.isEmpty {
                            contactRow(icon: "envelope.fill", text: email)
                        }
                        if !phone.isEmpty {
                            contactRow(icon: "phone.fill", text: phone)
                        }
                    }

                    // MARK: - Account Section
                    sectionTitle("Account")
                    card {

                        NavigationLink {
                            PersonalInformationView()
                        } label: {
                            navigationRow(
                                icon: "person.fill",
                                color: .blue,
                                title: "Personal Information"
                            )
                        }
                        .buttonStyle(.plain)

                        Divider().background(Color.white.opacity(0.1))

                        NavigationLink {
                            SecurityPrivacyView()
                        } label: {
                            navigationRow(
                                icon: "shield.fill",
                                color: .green,
                                title: "Security & Privacy"
                            )
                        }
                        .buttonStyle(.plain)
                    }

   
                    // MARK: - Other
                    sectionTitle("Other")
                    card {
                        Button {
                            logout()
                        } label: {
                            navigationRow(
                                icon: "arrow.right.square.fill",
                                color: .red,
                                title: "Logout"
                            )
                        }
                    }

                    Spacer()
                }
                .padding()
            }
            .onAppear {
                fetchProfile()
            }
            .fullScreenCover(isPresented: $showLogin) {
                NavigationStack {
                    LoginView()
                }
                .environmentObject(session)
            }
        }
    }

    // MARK: - FETCH PROFILE (GET)

    private func fetchProfile() {

        guard let savedEmail = UserDefaults.standard.string(forKey: "userEmail") else {
            return
        }

        guard let url = URL(
            string: "http://localhost/agrirent/profile.php?email=\(savedEmail)"
                .addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed)!
        ) else { return }

        URLSession.shared.dataTask(with: url) { data, _, error in

            if let error = error {
                print("❌ Profile fetch error:", error.localizedDescription)
                return
            }

            guard let data = data else { return }

            if let json = try? JSONSerialization.jsonObject(with: data) as? [String: Any],
               let success = json["success"] as? Bool,
               success,
               let profile = json["data"] as? [String: Any] {

                DispatchQueue.main.async {
                    fullName = profile["full_name"] as? String ?? ""
                    email    = profile["email"] as? String ?? ""
                    phone    = profile["phone"] as? String ?? ""
                    location = profile["location"] as? String ?? ""
                }
            }
        }.resume()
    }

    // MARK: - LOGOUT

    private func logout() {
        session.logout()
        showLogin = true
    }


    // MARK: - UI Components

    func contactRow(icon: String, text: String) -> some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .foregroundColor(.gray)
            Text(text)
                .foregroundColor(.gray)
                .font(.system(size: 14))
        }
    }

    func sectionTitle(_ title: String) -> some View {
        Text(title)
            .foregroundColor(.gray)
            .font(.system(size: 13, weight: .medium))
    }

    func navigationRow(icon: String, color: Color, title: String) -> some View {
        HStack {
            HStack(spacing: 12) {
                Image(systemName: icon)
                    .foregroundColor(color)
                Text(title)
                    .foregroundColor(.white)
            }
            Spacer()
            Image(systemName: "chevron.right")
                .foregroundColor(.gray)
                .font(.system(size: 14))
        }
        .padding(.vertical, 6)
    }

    func card<Content: View>(@ViewBuilder content: () -> Content) -> some View {
        VStack(spacing: 12) {
            content()
        }
        .padding()
        .background(Color.white.opacity(0.08))
        .cornerRadius(14)
    }
}

#Preview {
    ProfileView()
        .previewDevice("iPhone 14 Pro")
        .preferredColorScheme(.dark)
}
