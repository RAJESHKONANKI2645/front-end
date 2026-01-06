//
// resetpassword.swift
// Agri Connect
//
import SwiftUI

struct ResetPasswordView: View {
    @State private var email: String = ""
    @State private var goToReset = false
    @State private var isSending = false
    @State private var showAlert = false
    @State private var alertMessage = ""

    var body: some View {
        NavigationStack {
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
                
                VStack(alignment: .leading, spacing: 20) {

                    // ✅ Back to Login → LoginView
                    NavigationLink {
                        LoginView()
                    } label: {
                        HStack {
                            Image(systemName: "chevron.left")
                                .foregroundColor(.white.opacity(0.7))
                            Text("Back to Login")
                                .foregroundColor(.white.opacity(0.7))
                                .font(.system(size: 14))
                        }
                    }
                    .padding(.top, 20)

                    Spacer().frame(height: 40)
                    
                    // Title
                    Text("Reset Password")
                        .font(.system(size: 28, weight: .bold))
                        .foregroundColor(.white)
                    
                    // Subtitle
                    Text("Enter your email to receive a password reset link")
                        .font(.system(size: 15))
                        .foregroundColor(.white.opacity(0.7))
                        .padding(.bottom, 20)
                    
                    // Email Label
                    Text("Email Address")
                        .foregroundColor(.white.opacity(0.8))
                        .font(.system(size: 14))
                    
                    // Email TextField
                    TextField(
                        "",
                        text: $email,
                        prompt: Text("Enter your email address")
                            .foregroundColor(.white.opacity(0.5))
                    )
                    .keyboardType(.emailAddress)
                    .autocapitalization(.none)
                    .padding()
                    .background(Color.white.opacity(0.08))
                    .cornerRadius(10)
                    .foregroundColor(.white)
                    
                    Spacer().frame(height: 30)
                    
                    // Hidden NavigationLink → Success View
                    NavigationLink(
                        destination: ResetPasswordSuccessView(email: email),
                        isActive: $goToReset
                    ) {
                        EmptyView()
                    }
                    .hidden()
                    
                    // Send Reset Link Button
                    Button(action: sendResetLink) {
                        HStack {
                            Spacer()
                            if isSending {
                                ProgressView()
                                    .progressViewStyle(.circular)
                                    .scaleEffect(0.8)
                                    .tint(.white)
                            } else {
                                Text("Verify")
                                    .font(.system(size: 16, weight: .semibold))
                                    .foregroundColor(.white)
                            }
                            Spacer()
                        }
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color(red: 22/255, green: 187/255, blue: 137/255))
                        .cornerRadius(12)
                        .shadow(color: Color.green.opacity(0.4), radius: 8, y: 4)
                    }
                    .disabled(email.isEmpty || isSending)
                    .opacity(email.isEmpty || isSending ? 0.6 : 1)
                    
                    Spacer()
                }
                .padding(.horizontal, 24)
            }
            .navigationBarHidden(true)
        }
        .preferredColorScheme(.dark)
        .textInputAutocapitalization(.never)
        .alert("Password Reset", isPresented: $showAlert) {
            Button("OK", role: .cancel) { }
        } message: {
            Text(alertMessage)
        }
    }
    
    private func sendResetLink() {
        guard !email.isEmpty else { return }
        isSending = true

        // First check if email exists in database
        guard let url = URL(string: "http://localhost/agrirent/resetpassword.php?email=\(email.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? email)") else {
            isSending = false
            alertMessage = "Invalid URL"
            showAlert = true
            return
        }

        URLSession.shared.dataTask(with: url) { data, response, error in
            DispatchQueue.main.async {
                isSending = false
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
                if let exists = json["exists"] as? Bool, exists == true {
                    // Email exists, proceed to reset password
                    DispatchQueue.main.async {
                        goToReset = true
                    }
                } else {
                    DispatchQueue.main.async {
                        alertMessage = json["message"] as? String ?? "Email not registered"
                        showAlert = true
                    }
                }
            } else {
                // If resetpassword.php doesn't exist yet, just proceed
                DispatchQueue.main.async {
                    goToReset = true
                }
            }
        }.resume()
    }
}

// MARK: - Preview
struct ResetPasswordView_Previews: PreviewProvider {
    static var previews: some View {
        ResetPasswordView()
            .previewDevice("iPhone 14 Pro")
            .preferredColorScheme(.dark)
    }
}
