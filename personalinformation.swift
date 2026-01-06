//
//  PersonalInformationView.swift
//  Agri Connect
//

import SwiftUI

struct PersonalInformationView: View {

    // MARK: - User Data (email must come from login)
    @State private var fullName = ""
    @State private var email = ""        // PRIMARY KEY
    @State private var phone = ""
    @State private var location = ""
    @State private var address = ""

    @State private var isLoading = false

    var body: some View {
        ZStack {
            LinearGradient(
                gradient: Gradient(colors: [
                    Color.black.opacity(0.9),
                    Color.black.opacity(0.75)
                ]),
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()

            VStack(spacing: 20) {

                // MARK: - Profile Picture (UI only)
                VStack(spacing: 12) {
                    ZStack(alignment: .bottomTrailing) {
                        Circle()
                            .fill(Color.gray.opacity(0.4))
                            .frame(width: 90, height: 90)
                            .overlay(
                                Image(systemName: "person.fill")
                                    .foregroundColor(.white)
                                    .font(.system(size: 36))
                            )

                        Circle()
                            .fill(Color.green)
                            .frame(width: 28, height: 28)
                            .overlay(
                                Image(systemName: "camera.fill")
                                    .foregroundColor(.white)
                                    .font(.system(size: 14))
                            )
                    }

                    Text("Tap to change profile picture")
                        .foregroundColor(.gray)
                        .font(.system(size: 13))
                }
                .frame(maxWidth: .infinity)
                .padding()
                .background(Color.white.opacity(0.08))
                .cornerRadius(16)

                // MARK: - Personal Info Fields
                VStack(alignment: .leading, spacing: 18) {

                    Text("Personal Information")
                        .foregroundColor(.white)
                        .font(.system(size: 18, weight: .semibold))

                    infoField(title: "Full Name", text: $fullName)

                    infoField(title: "Email Address", text: $email)
                        .disabled(true)
                        .opacity(0.7)

                    infoField(title: "Phone Number", text: $phone)
                    infoField(title: "Location", text: $location)
                    infoField(title: "Address", text: $address)
                }
                .padding()
                .background(Color.white.opacity(0.08))
                .cornerRadius(16)

                // MARK: - Save Button
                Button {
                    updateProfile()
                } label: {
                    if isLoading {
                        ProgressView()
                            .tint(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                    } else {
                        Text("Save Changes")
                            .foregroundColor(.white)
                            .font(.system(size: 16, weight: .semibold))
                            .frame(maxWidth: .infinity)
                            .padding()
                    }
                }
                .background(Color.green)
                .cornerRadius(12)
                .disabled(isLoading)

                Spacer()
            }
            .padding()
        }
        .onAppear {
            fetchProfile()
        }
        .preferredColorScheme(.dark)
    }

    // MARK: - Input Field UI
    func infoField(title: String, text: Binding<String>) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title)
                .foregroundColor(.gray)
                .font(.system(size: 13))

            TextField("", text: text)
                .foregroundColor(.white)
                .padding(.vertical, 8)
                .padding(.horizontal, 10)
                .background(Color.white.opacity(0.1))
                .cornerRadius(8)
        }
    }

    // MARK: - GET: Fetch Profile
    private func fetchProfile() {

        // Email from login/session
        email = UserDefaults.standard.string(forKey: "userEmail") ?? email

        guard let url = URL(
            string: "http://localhost/agrirent/profile.php?email=\(email)"
                .addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed)!
        ) else { return }

        isLoading = true

        URLSession.shared.dataTask(with: url) { data, _, error in
            DispatchQueue.main.async {
                isLoading = false
            }

            if let error = error {
                print("❌ Fetch error:", error.localizedDescription)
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
                    address  = profile["address"] as? String ?? ""
                }
            }
        }.resume()
    }

    // MARK: - POST: Update Profile
    private func updateProfile() {

        guard let url = URL(string: "http://localhost/agrirent/profile.php") else {
            return
        }

        isLoading = true

        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")

        let body: [String: Any] = [
            "email": email,
            "fullName": fullName,
            "phone": phone,
            "location": location,
            "address": address
        ]

        request.httpBody = try? JSONSerialization.data(withJSONObject: body)

        URLSession.shared.dataTask(with: request) { data, _, error in
            DispatchQueue.main.async {
                isLoading = false
            }

            if let error = error {
                print("❌ Update error:", error.localizedDescription)
                return
            }

            guard let data = data else { return }

            if let json = try? JSONSerialization.jsonObject(with: data) as? [String: Any],
               let success = json["success"] as? Bool,
               success {
                print("✅ Profile updated")
            }
        }.resume()
    }
}

// MARK: - Preview
#Preview {
    PersonalInformationView()
        .previewDevice("iPhone 14 Pro")
        .preferredColorScheme(.dark)
}

