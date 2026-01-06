//
// create.swift
// Agri Connect
//
import SwiftUI

struct CreateAccountView: View {

    @State private var fullName = ""
    @State private var email = ""
    @State private var phone = ""
    @State private var password = ""
    @State private var showPassword = false
    @State private var acceptedTerms = false
    @State private var isCreating = false
    @State private var goToApp = false
    @State private var showAlert = false
    @State private var alertMessage = ""

    private let background = Color(red: 8/255, green: 17/255, blue: 28/255)
    private let accentStart = Color(red: 0/255, green: 200/255, blue: 150/255)
    private let accentEnd = Color(red: 3/255, green: 169/255, blue: 120/255)

    var body: some View {
        NavigationStack {
            ZStack {
                background.ignoresSafeArea()

                VStack(spacing: 20) {

                    Spacer().frame(height: 36)

                    VStack(spacing: 8) {
                        Text("Create Account")
                            .font(.system(size: 26, weight: .bold))
                            .foregroundColor(.white)

                        Text("Sign up to start using AgriRent")
                            .font(.system(size: 14))
                            .foregroundColor(.white.opacity(0.6))
                    }

                    VStack(spacing: 14) {
                        LabeledField(
                            label: "Full Name",
                            placeholder: "Enter your full name",
                            text: $fullName
                        )

                        LabeledField(
                            label: "Email",
                            placeholder: "Enter your email",
                            text: $email,
                            keyboard: .emailAddress
                        )

                        LabeledField(
                            label: "Phone",
                            placeholder: "Enter your phone",
                            text: $phone,
                            keyboard: .phonePad
                        )

                        PasswordField(
                            label: "Password",
                            placeholder: "Create a password",
                            text: $password,
                            showPassword: $showPassword
                        )
                    }
                    .padding(.horizontal, 28)

                    // MARK: - Terms
                    HStack(spacing: 10) {
                        Button {
                            acceptedTerms.toggle()
                        } label: {
                            ZStack {
                                RoundedRectangle(cornerRadius: 4)
                                    .stroke(
                                        acceptedTerms ? accentStart : .white.opacity(0.18),
                                        lineWidth: 1.5
                                    )
                                    .frame(width: 20, height: 20)
                                    .background(acceptedTerms ? accentStart : .clear)

                                if acceptedTerms {
                                    Image(systemName: "checkmark")
                                        .font(.system(size: 12, weight: .bold))
                                        .foregroundColor(.white)
                                }
                            }
                        }
                        .buttonStyle(.plain)

                        Text("I agree to the")
                            .font(.system(size: 13))
                            .foregroundColor(.white.opacity(0.75))

                        Text("Terms & Conditions")
                            .font(.system(size: 13, weight: .semibold))
                            .foregroundColor(accentStart)

                        Spacer()
                    }
                    .padding(.horizontal, 28)

                    // Hidden navigation to app
                    NavigationLink(
                        destination: AgriRentAppView()
                            .navigationBarBackButtonHidden(true),
                        isActive: $goToApp
                    ) {
                        EmptyView()
                    }
                    .hidden()

                    // MARK: - Create Account Button
                    Button(action: createAccount) {
                        HStack {
                            Spacer()
                            if isCreating {
                                ProgressView()
                                    .scaleEffect(0.8)
                                    .tint(.white)
                            } else {
                                Text("Create Account")
                                    .font(.system(size: 16, weight: .semibold))
                                    .foregroundColor(.white)
                            }
                            Spacer()
                        }
                        .padding(.vertical, 14)
                        .frame(maxWidth: .infinity)
                        .background(
                            LinearGradient(
                                gradient: Gradient(colors: [accentStart, accentEnd]),
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .cornerRadius(12)
                        .shadow(color: accentStart.opacity(0.28), radius: 18)
                        .padding(.horizontal, 28)
                    }
                    .disabled(!canCreate || isCreating)
                    .opacity(canCreate && !isCreating ? 1 : 0.6)

                    Spacer()

                    HStack {
                        Text("Already have an account?")
                            .font(.system(size: 13))
                            .foregroundColor(.white.opacity(0.7))

                        NavigationLink(destination: LoginView()) {
                            Text("Log In")
                                .font(.system(size: 13, weight: .semibold))
                                .foregroundColor(accentStart)
                        }
                    }
                    .padding(.bottom, 28)
                }
            }
            .navigationBarHidden(true)
        }
        .preferredColorScheme(.dark)
        .textInputAutocapitalization(.never)
        .autocorrectionDisabled()
        .alert("Registration", isPresented: $showAlert) {
            Button("OK", role: .cancel) { }
        } message: {
            Text(alertMessage)
        }
    }

    private var canCreate: Bool {
        !fullName.trimmingCharacters(in: .whitespaces).isEmpty &&
        !email.trimmingCharacters(in: .whitespaces).isEmpty &&
        !phone.trimmingCharacters(in: .whitespaces).isEmpty &&
        password.count >= 6 &&
        acceptedTerms
    }

    private func createAccount() {
        guard canCreate else { return }
        isCreating = true

        guard let url = URL(string: "http://localhost/agrirent/signup.php") else {
            isCreating = false
            alertMessage = "Invalid server URL"
            showAlert = true
            return
        }

        var request = URLRequest(url: url)
        request.httpMethod = "POST"

        // Prepare form data (signup.php expects POST form-data)
        let postData = "fullName=\(fullName)&email=\(email)&phone=\(phone)&password=\(password)"
        request.httpBody = postData.data(using: .utf8)
        request.setValue("application/x-www-form-urlencoded", forHTTPHeaderField: "Content-Type")

        URLSession.shared.dataTask(with: request) { data, response, error in
            DispatchQueue.main.async {
                isCreating = false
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
                print("📦 Signup response:", json)

                if let success = json["success"] as? Bool, success == true {
                    // ✅ Save email to UserDefaults for session
                    UserDefaults.standard.set(email, forKey: "userEmail")
                    UserDefaults.standard.set(fullName, forKey: "userFullName")
                    
                    DispatchQueue.main.async {
                        goToApp = true
                    }
                } else {
                    let message = json["message"] as? String ?? "Registration failed"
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

// MARK: - Supporting Views

struct LabeledField: View {
    let label, placeholder: String
    @Binding var text: String
    var keyboard: UIKeyboardType = .default

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(label)
                .font(.system(size: 13))
                .foregroundColor(.white.opacity(0.8))

            TextField(
                "",
                text: $text,
                prompt: Text(placeholder).foregroundColor(.white.opacity(0.45))
            )
            .keyboardType(keyboard)
            .foregroundColor(.white)
            .padding(14)
            .background(Color.white.opacity(0.04))
            .cornerRadius(10)
        }
    }
}

struct PasswordField: View {
    let label, placeholder: String
    @Binding var text: String
    @Binding var showPassword: Bool

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {

            Text(label)
                .font(.system(size: 13))
                .foregroundColor(.white.opacity(0.8))

            HStack {
                if showPassword {
                    TextField(
                        "",
                        text: $text,
                        prompt: Text(placeholder)
                            .foregroundColor(.white.opacity(0.45))
                    )
                    .foregroundColor(.white)
                } else {
                    SecureField(
                        "",
                        text: $text,
                        prompt: Text(placeholder)
                            .foregroundColor(.white.opacity(0.45))
                    )
                    .foregroundColor(.white)
                }

                // 👁️ Eye icon (no text)
                Button {
                    showPassword.toggle()
                } label: {
                    Image(systemName: "eye")
                        .foregroundColor(.white.opacity(0.6))
                        .font(.system(size: 16))
                }
            }
            .padding(14)
            .background(Color.white.opacity(0.04))
            .cornerRadius(10)
        }
    }
}

// MARK: - Preview
#Preview {
    CreateAccountView()
}

