//
// login.swift
// Agri Connect
//
import SwiftUI

struct LoginView: View {

    @State private var emailOrPhone = ""
    @State private var password = ""
    @State private var showPassword = false
    @State private var isLoading = false
    @State private var showAlert = false
    @State private var alertMessage = ""
    @State private var navigateToApp = false  // Only true after successful DB verification
    
    @EnvironmentObject var session: SessionManager
    
    // Form validation
    private var isFormValid: Bool {
        !emailOrPhone.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty &&
        !password.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [
                    Color(red: 9/255, green: 16/255, blue: 32/255),
                    Color(red: 14/255, green: 28/255, blue: 52/255)
                ],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()

            VStack(spacing: 24) {

                Spacer().frame(height: 60)

                Text("Welcome Back")
                    .font(.system(size: 32, weight: .semibold))
                    .foregroundColor(.white)

                Text("Log in to your Agri Rent account")
                    .font(.system(size: 14))
                    .foregroundColor(.gray)

                // MARK: - Input Fields
                VStack(spacing: 20) {

                    // Email / Phone
                    VStack(alignment: .leading, spacing: 6) {
                        Text("Email or Phone")
                            .foregroundColor(.gray)
                            .font(.system(size: 13))

                        TextField("Enter your email or phone", text: $emailOrPhone)
                            .foregroundColor(.white)
                            .padding()
                            .background(Color.white.opacity(0.08))
                            .cornerRadius(12)
                            .autocapitalization(.none)
                            .textInputAutocapitalization(.never)
                    }

                    // Password
                    VStack(alignment: .leading, spacing: 6) {
                        Text("Password")
                            .foregroundColor(.gray)
                            .font(.system(size: 13))

                        HStack {
                            if showPassword {
                                TextField("Enter your password", text: $password)
                                    .foregroundColor(.white)
                            } else {
                                SecureField("Enter your password", text: $password)
                                    .foregroundColor(.white)
                            }

                            Button {
                                showPassword.toggle()
                            } label: {
                                Image(systemName: showPassword ? "eye.slash" : "eye")
                                    .foregroundColor(.gray)
                            }
                        }
                        .padding()
                        .background(Color.white.opacity(0.08))
                        .cornerRadius(12)
                    }
                }

                // Forgot Password
                HStack {
                    Spacer()
                    NavigationLink("Forgot Password?") {
                        ResetPasswordView()
                    }
                    .foregroundColor(.green)
                }

                // MARK: - Login Button
                Button(action: performLogin) {
                    HStack {
                        if isLoading {
                            ProgressView()
                                .progressViewStyle(CircularProgressViewStyle(tint: .white))
                                .padding(.trailing, 8)
                        }
                        Text(isLoading ? "Verifying..." : "Log In")
                            .foregroundColor(.white)
                            .font(.system(size: 18, weight: .semibold))
                    }
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(isFormValid && !isLoading ? Color.green : Color.gray.opacity(0.5))
                    .cornerRadius(14)
                }
                .disabled(!isFormValid || isLoading)

                // Sign up
                HStack {
                    Text("Don't have an account?")
                        .foregroundColor(.gray)

                    NavigationLink("Sign Up") {
                        CreateAccountView()
                    }
                    .foregroundColor(.green)
                }

                Spacer()
            }
            .padding(.horizontal, 24)
        }
        .alert("Login Failed", isPresented: $showAlert) {
            Button("OK", role: .cancel) { }
        } message: {
            Text(alertMessage)
        }
        .onChange(of: navigateToApp) { success in
            if success {
                // Only login AFTER successful database verification
                session.isLoggedIn = true
            }
        }
        .preferredColorScheme(.dark)
    }

    // MARK: - Login with Database Verification
    private func performLogin() {
        // Clear any previous state
        navigateToApp = false
        
        let email = emailOrPhone.trimmingCharacters(in: .whitespacesAndNewlines)
        let pwd = password.trimmingCharacters(in: .whitespacesAndNewlines)
        
        // Validate inputs
        guard !email.isEmpty else {
            alertMessage = "Please enter email or phone"
            showAlert = true
            return
        }
        
        guard !pwd.isEmpty else {
            alertMessage = "Please enter password"
            showAlert = true
            return
        }

        // Start loading
        isLoading = true
        
        // API URL - Make sure XAMPP is running!
        guard let url = URL(string: "http://localhost/agrirent/login.php") else {
            isLoading = false
            alertMessage = "Server URL error"
            showAlert = true
            return
        }

        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.timeoutInterval = 15

        let body: [String: Any] = [
            "emailOrPhone": email,
            "password": pwd
        ]
        request.httpBody = try? JSONSerialization.data(withJSONObject: body)

        print("🔄 Login attempt: \(email)")

        URLSession.shared.dataTask(with: request) { data, response, error in
            DispatchQueue.main.async {
                isLoading = false
            }

            // Network error
            if let error = error {
                print("❌ Network error: \(error)")
                DispatchQueue.main.async {
                    alertMessage = "Cannot connect to server. Make sure XAMPP is running."
                    showAlert = true
                }
                return
            }

            // No data
            guard let data = data else {
                print("❌ No response data")
                DispatchQueue.main.async {
                    alertMessage = "No response from server"
                    showAlert = true
                }
                return
            }

            // Parse response
            do {
                if let json = try JSONSerialization.jsonObject(with: data) as? [String: Any] {
                    print("📦 Server response: \(json)")

                    let success = json["success"] as? Bool ?? false
                    
                    if success {
                        // ✅ DATABASE VERIFIED - User exists with correct password
                        let userEmail = json["email"] as? String ?? email
                        print("✅ Login verified for: \(userEmail)")
                        
                        DispatchQueue.main.async {
                            // Save email and trigger navigation
                            UserDefaults.standard.set(userEmail, forKey: "userEmail")
                            session.userEmail = userEmail
                            navigateToApp = true  // This triggers session.isLoggedIn = true
                        }
                    } else {
                        // ❌ DATABASE REJECTED - Wrong credentials
                        let message = json["message"] as? String ?? "Invalid email or password"
                        print("❌ Login rejected: \(message)")
                        
                        DispatchQueue.main.async {
                            alertMessage = message
                            showAlert = true
                        }
                    }
                } else {
                    DispatchQueue.main.async {
                        alertMessage = "Invalid server response"
                        showAlert = true
                    }
                }
            } catch {
                print("❌ JSON parse error: \(error)")
                DispatchQueue.main.async {
                    alertMessage = "Failed to process response"
                    showAlert = true
                }
            }
        }.resume()
    }
}

// MARK: - Preview
struct LoginView_Previews: PreviewProvider {
    static var previews: some View {
        NavigationStack {
            LoginView()
                .environmentObject(SessionManager())
        }
        .previewDevice("iPhone 14 Pro")
        .preferredColorScheme(.dark)
    }
}
