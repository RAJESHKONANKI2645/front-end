//
//  change password.swift
//  Agri Connect
//
//  Created by Mac-24 on 18/12/25.
//
import SwiftUI

struct ChangePasswordView: View {

    @Environment(\.dismiss) private var dismiss   // ✅ for going back

    @State private var currentPassword = ""
    @State private var newPassword = ""
    @State private var confirmPassword = ""

    @State private var showCurrent = false
    @State private var showNew = false
    @State private var showConfirm = false
    
    @State private var isUpdating = false
    @State private var showAlert = false
    @State private var alertMessage = ""

    var body: some View {
        ZStack {
            // Background
            Color.black
                .ignoresSafeArea()

            VStack(alignment: .leading, spacing: 24) {

                // MARK: - Header
                HStack {
                    Button {
                        dismiss()   // ✅ Back to SecurityPrivacyView
                    } label: {
                        Image(systemName: "chevron.left")
                            .foregroundColor(.white)
                            .font(.system(size: 18))
                    }

                    Spacer()

                    Text("Change Password")
                        .foregroundColor(.white)
                        .font(.system(size: 18, weight: .semibold))

                    Spacer()
                }

                Spacer().frame(height: 10)

                // MARK: - Current Password
                VStack(alignment: .leading, spacing: 8) {
                    Text("Current Password")
                        .foregroundColor(.gray)
                        .font(.system(size: 14))

                    passwordField(
                        placeholder: "Enter your current password",
                        text: $currentPassword,
                        isVisible: $showCurrent
                    )

                    HStack {
                        Spacer()
                        Button("Forgot Current Password?") {
                            // optional action
                        }
                        .foregroundColor(.green)
                        .font(.system(size: 14))
                    }
                }

                // MARK: - New Password
                VStack(alignment: .leading, spacing: 8) {
                    Text("New Password")
                        .foregroundColor(.gray)
                        .font(.system(size: 14))

                    passwordField(
                        placeholder: "Enter your new password",
                        text: $newPassword,
                        isVisible: $showNew
                    )
                }

                // MARK: - Confirm Password
                VStack(alignment: .leading, spacing: 8) {
                    Text("Confirm New Password")
                        .foregroundColor(.gray)
                        .font(.system(size: 14))

                    passwordField(
                        placeholder: "Confirm your new password",
                        text: $confirmPassword,
                        isVisible: $showConfirm
                    )
                }

                Spacer()

                // MARK: - Save Button
                Button(action: changePassword) {
                    HStack {
                        Spacer()
                        if isUpdating {
                            ProgressView()
                                .tint(.white)
                        } else {
                            Text("Save Changes")
                                .foregroundColor(.black)
                                .font(.system(size: 16, weight: .semibold))
                        }
                        Spacer()
                    }
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.green)
                    .cornerRadius(14)
                }
                .disabled(isUpdating || currentPassword.isEmpty || newPassword.count < 6 || newPassword != confirmPassword)
                .opacity(isUpdating || currentPassword.isEmpty || newPassword.count < 6 || newPassword != confirmPassword ? 0.6 : 1)
            }
            .padding()
        }
        .navigationBarHidden(true)
        .alert("Change Password", isPresented: $showAlert) {
            Button("OK", role: .cancel) {
                if alertMessage.contains("successfully") {
                    dismiss()
                }
            }
        } message: {
            Text(alertMessage)
        }
    }

    // MARK: - Change Password API Call
    private func changePassword() {
        guard !currentPassword.isEmpty else {
            alertMessage = "Please enter current password"
            showAlert = true
            return
        }

        guard newPassword.count >= 6 else {
            alertMessage = "New password must be at least 6 characters"
            showAlert = true
            return
        }

        guard newPassword == confirmPassword else {
            alertMessage = "New passwords do not match"
            showAlert = true
            return
        }

        let email = UserDefaults.standard.string(forKey: "userEmail") ?? ""
        guard !email.isEmpty else {
            alertMessage = "User session not found. Please login again."
            showAlert = true
            return
        }

        isUpdating = true

        guard let url = URL(string: "http://localhost/agrirent/changepassword.php") else {
            isUpdating = false
            alertMessage = "Invalid server URL"
            showAlert = true
            return
        }

        var request = URLRequest(url: url)
        request.httpMethod = "POST"

        // changepassword.php expects form-data
        let postData = "email=\(email)&current_password=\(currentPassword)&new_password=\(newPassword)&confirm_password=\(confirmPassword)"
        request.httpBody = postData.data(using: .utf8)
        request.setValue("application/x-www-form-urlencoded", forHTTPHeaderField: "Content-Type")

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
                        alertMessage = "Password changed successfully!"
                        showAlert = true
                    }
                } else {
                    let message = json["message"] as? String ?? "Failed to change password"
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

    // MARK: - Password Field
    func passwordField(
        placeholder: String,
        text: Binding<String>,
        isVisible: Binding<Bool>
    ) -> some View {
        HStack {
            if isVisible.wrappedValue {
                TextField(placeholder, text: text)
            } else {
                SecureField(placeholder, text: text)
            }

            Button {
                isVisible.wrappedValue.toggle()
            } label: {
                Image(systemName: isVisible.wrappedValue ? "eye.slash" : "eye")
                    .foregroundColor(.gray)
            }
        }
        .foregroundColor(.white)
        .padding()
        .background(Color.white.opacity(0.1))
        .cornerRadius(12)
    }
}

// MARK: - Preview
struct ChangePasswordView_Previews: PreviewProvider {
    static var previews: some View {
        NavigationStack {
            ChangePasswordView()
        }
        .previewDevice("iPhone 14 Pro")
        .preferredColorScheme(.dark)
    }
}


