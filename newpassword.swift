//
//  newpassword.swift
//  Agri Connect
//
//  Created by Mac-24 on 17/12/25.
//
import SwiftUI

struct ResetPasswordSuccessView: View {

    let email: String  // Passed from ResetPasswordView

    // MARK: - Password Inputs
    @State private var newPassword = ""
    @State private var retypePassword = ""
    @State private var isUpdating = false
    @State private var showAlert = false
    @State private var alertMessage = ""
    @State private var goToLogin = false

    var body: some View {
        ZStack {
            // Background Gradient
            LinearGradient(
                gradient: Gradient(colors: [
                    Color(red: 16/255, green: 24/255, blue: 40/255),
                    Color(red: 10/255, green: 16/255, blue: 28/255)
                ]),
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()

            VStack(spacing: 24) {

                // Back to Login
                HStack {
                    NavigationLink {
                        LoginView()
                    } label: {
                        HStack(spacing: 6) {
                            Image(systemName: "chevron.left")
                                .foregroundColor(.white.opacity(0.7))

                            Text("Back to Login")
                                .foregroundColor(.white.opacity(0.7))
                                .font(.system(size: 14))
                        }
                    }

                    Spacer()
                }
                .padding(.top, 20)

                Spacer().frame(height: 20)

                // Title
                Text("Email Verified")
                    .font(.system(size: 28, weight: .bold))
                    .foregroundColor(.white)

                // Success Card
                VStack(spacing: 16) {

                    ZStack {
                        Circle()
                            .fill(Color(red: 22/255, green: 187/255, blue: 137/255))
                            .frame(width: 60, height: 60)

                        Image(systemName: "checkmark")
                            .font(.system(size: 24, weight: .bold))
                            .foregroundColor(.white)
                    }

                    Text("Your email has been successfully verified")
                        .multilineTextAlignment(.center)
                        .font(.system(size: 14))
                        .foregroundColor(.white.opacity(0.8))

                    Text(email)
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundColor(.white)
                }
                .padding(24)
                .frame(maxWidth: .infinity)
                .background(Color(red: 17/255, green: 46/255, blue: 51/255))
                .cornerRadius(16)

                Spacer().frame(height: 10)

                // MARK: - Create New Password
                VStack(alignment: .leading, spacing: 8) {
                    Text("Create New Password")
                        .foregroundColor(.white.opacity(0.8))
                        .font(.system(size: 14))

                    SecureField("Enter new password", text: $newPassword)
                        .foregroundColor(.white)
                        .padding()
                        .background(Color.white.opacity(0.08))
                        .cornerRadius(12)
                }

                // MARK: - Retype Password
                VStack(alignment: .leading, spacing: 8) {
                    Text("Retype Password")
                        .foregroundColor(.white.opacity(0.8))
                        .font(.system(size: 14))

                    SecureField("Re-enter password", text: $retypePassword)
                        .foregroundColor(.white)
                        .padding()
                        .background(Color.white.opacity(0.08))
                        .cornerRadius(12)
                }

                Spacer()

                // Hidden NavigationLink for programmatic navigation
                NavigationLink(destination: LoginView(), isActive: $goToLogin) {
                    EmptyView()
                }
                .hidden()

                // ✅ Create New Password Button with API call
                Button(action: updatePassword) {
                    HStack {
                        Spacer()
                        if isUpdating {
                            ProgressView()
                                .tint(.white)
                        } else {
                            Text("Create New Password")
                                .font(.system(size: 16, weight: .semibold))
                                .foregroundColor(.black)
                        }
                        Spacer()
                    }
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color(red: 22/255, green: 187/255, blue: 137/255))
                    .cornerRadius(12)
                }
                .disabled(newPassword.count < 6 || newPassword != retypePassword || isUpdating)
                .opacity(newPassword.count >= 6 && newPassword == retypePassword && !isUpdating ? 1 : 0.6)

                Spacer()
            }
            .padding(.horizontal, 24)
        }
        .navigationBarHidden(true)
        .navigationBarBackButtonHidden(true)
        .preferredColorScheme(.dark)
        .alert("Password Update", isPresented: $showAlert) {
            Button("OK", role: .cancel) {
                if alertMessage.contains("successfully") {
                    goToLogin = true
                }
            }
        } message: {
            Text(alertMessage)
        }
    }

    // MARK: - Update Password API Call
    private func updatePassword() {
        guard newPassword.count >= 6 else {
            alertMessage = "Password must be at least 6 characters"
            showAlert = true
            return
        }

        guard newPassword == retypePassword else {
            alertMessage = "Passwords do not match"
            showAlert = true
            return
        }

        isUpdating = true

        guard let url = URL(string: "http://localhost/agrirent/newpassword.php") else {
            isUpdating = false
            alertMessage = "Invalid server URL"
            showAlert = true
            return
        }

        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")

        let body: [String: Any] = [
            "email": email,
            "new_password": newPassword,
            "retype_password": retypePassword
        ]
        request.httpBody = try? JSONSerialization.data(withJSONObject: body)

        URLSession.shared.dataTask(with: request) { data, response, error in
            DispatchQueue.main.async {
                isUpdating = false
            }

            if let error = error {
                DispatchQueue.main.async {
                    alertMessage = "Network error: \(error.localizedDescription)"
                    showAlert = true
                }
                return
            }

            guard let data = data else {
                DispatchQueue.main.async {
                    alertMessage = "No response from server"
                    showAlert = true
                }
                return
            }

            if let json = try? JSONSerialization.jsonObject(with: data) as? [String: Any] {
                if let success = json["success"] as? Bool, success == true {
                    DispatchQueue.main.async {
                        alertMessage = "Password updated successfully! Please login with your new password."
                        showAlert = true
                    }
                } else {
                    let message = json["message"] as? String ?? json["error"] as? String ?? "Failed to update password"
                    DispatchQueue.main.async {
                        alertMessage = message
                        showAlert = true
                    }
                }
            } else {
                DispatchQueue.main.async {
                    alertMessage = "Failed to process server response"
                    showAlert = true
                }
            }
        }.resume()
    }
}

// MARK: - Preview
struct ResetPasswordSuccessView_Previews: PreviewProvider {
    static var previews: some View {
        NavigationStack {
            ResetPasswordSuccessView(email: "test@example.com")
        }
        .previewDevice("iPhone 14 Pro")
        .preferredColorScheme(.dark)
    }
}



