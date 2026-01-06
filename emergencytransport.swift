//
//  emergencytransport.swift
//  Agri Connect
//
//  Created by Mac-24 on 18/12/25.
//
import SwiftUI

struct EmergencyTransportView: View {

    // MARK: - State
    @State private var currentLocation = ""
    @State private var destination = ""
    @State private var contactNumber = ""
    @State private var emergencyDetails = ""
    
    @State private var isRequesting = false
    @State private var showAlert = false
    @State private var alertMessage = ""
    @State private var goToRequested = false

    var body: some View {
        NavigationStack {   // ✅ Required for navigation
            ZStack {
                // Background
                LinearGradient(
                    gradient: Gradient(colors: [
                        Color(red: 15/255, green: 23/255, blue: 42/255),
                        Color(red: 10/255, green: 15/255, blue: 30/255)
                    ]),
                    startPoint: .top,
                    endPoint: .bottom
                )
                .ignoresSafeArea()

                VStack(spacing: 0) {

                    // MARK: - Header (Back arrow removed)
                    HStack {
                        HStack(spacing: 6) {
                            Image(systemName: "exclamationmark.triangle.fill")
                                .foregroundColor(.red)

                            Text("Emergency Transport")
                                .foregroundColor(.white)
                                .font(.system(size: 17, weight: .semibold))
                        }

                        Spacer()
                    }
                    .padding()

                    ScrollView {
                        VStack(spacing: 18) {

                            // MARK: - Emergency Banner
                            HStack(alignment: .top, spacing: 12) {
                                Rectangle()
                                    .fill(Color.red)
                                    .frame(width: 4)

                                VStack(alignment: .leading, spacing: 6) {
                                    HStack {
                                        Image(systemName: "exclamationmark.triangle.fill")
                                            .foregroundColor(.red)
                                        Text("Emergency Service")
                                            .foregroundColor(.red)
                                            .font(.system(size: 15, weight: .semibold))
                                    }

                                    Text("This service is for urgent transport needs. A nearby provider will be assigned immediately.")
                                        .foregroundColor(.gray)
                                        .font(.system(size: 13))
                                }
                            }
                            .padding()
                            .background(Color.white.opacity(0.05))
                            .cornerRadius(12)

                            // MARK: - Emergency Details
                            card {
                                sectionTitle("Emergency Details", icon: "truck")

                                textField("Current Location", "Enter your current location", $currentLocation)
                                textField("Destination", "Enter destination", $destination)
                                textField("Contact Number", "Enter contact number", $contactNumber)

                                VStack(alignment: .leading, spacing: 6) {
                                    Text("Emergency Details")
                                        .foregroundColor(.gray)
                                        .font(.system(size: 13))

                                    TextEditor(text: $emergencyDetails)
                                        .foregroundColor(.white)
                                        .frame(height: 100)
                                        .padding(10)
                                        .background(Color.white.opacity(0.1))
                                        .cornerRadius(10)
                                        .overlay(
                                            Text(emergencyDetails.isEmpty ? "Describe the emergency situation..." : "")
                                                .foregroundColor(.gray)
                                                .padding(.leading, 16)
                                                .padding(.top, 16),
                                            alignment: .topLeading
                                        )
                                }
                            }

                            // MARK: - Response Time
                            HStack {
                                HStack(spacing: 6) {
                                    Image(systemName: "clock")
                                        .foregroundColor(.orange)
                                    Text("Expected Response Time")
                                        .foregroundColor(.gray)
                                        .font(.system(size: 13))
                                }

                                Spacer()

                                Text("URGENT")
                                    .foregroundColor(.red)
                                    .font(.system(size: 14, weight: .bold))
                            }

                            Text("5–10 minutes")
                                .foregroundColor(.white)
                                .font(.system(size: 14))

                            // MARK: - Important Notes
                            VStack(alignment: .leading, spacing: 8) {
                                Text("Important Notes:")
                                    .foregroundColor(.white)
                                    .font(.system(size: 15, weight: .semibold))

                                note("Emergency service incurs additional charges")
                                note("Nearest available provider will be assigned")
                                note("Keep your phone accessible for provider contact")
                                note("Payment can be made after service completion")
                            }
                        }
                        .padding()
                    }

                    // Hidden NavigationLink for programmatic navigation
                    NavigationLink(destination: EmergencyTransportRequestedView(), isActive: $goToRequested) {
                        EmptyView()
                    }
                    .hidden()

                    // MARK: - Request Button with API
                    Button(action: submitEmergencyRequest) {
                        HStack {
                            Spacer()
                            if isRequesting {
                                ProgressView()
                                    .tint(.white)
                            } else {
                                Text("Request Emergency Transport")
                                    .foregroundColor(.white)
                                    .font(.system(size: 16, weight: .semibold))
                            }
                            Spacer()
                        }
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.red)
                        .cornerRadius(14)
                    }
                    .disabled(isRequesting || currentLocation.isEmpty || destination.isEmpty || contactNumber.isEmpty || emergencyDetails.isEmpty)
                    .opacity(isRequesting || currentLocation.isEmpty || destination.isEmpty || contactNumber.isEmpty || emergencyDetails.isEmpty ? 0.6 : 1)
                    .padding(.horizontal)
                    .padding(.bottom, 6)

                    Text("By requesting, you agree to emergency service terms")
                        .foregroundColor(.gray)
                        .font(.system(size: 11))
                        .padding(.bottom, 10)
                }
            }
            .alert("Emergency Transport", isPresented: $showAlert) {
                Button("OK", role: .cancel) { }
            } message: {
                Text(alertMessage)
            }
        }
    }

    // MARK: - Submit Emergency Request API
    private func submitEmergencyRequest() {
        isRequesting = true

        guard let url = URL(string: "http://localhost/agrirent/request_emergency_transport.php") else {
            isRequesting = false
            alertMessage = "Invalid server URL"
            showAlert = true
            return
        }

        var request = URLRequest(url: url)
        request.httpMethod = "POST"

        let postData = "current_location=\(currentLocation)&destination=\(destination)&contact_number=\(contactNumber)&emergency_details=\(emergencyDetails)"
        
        request.httpBody = postData.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed)?.data(using: .utf8)
        request.setValue("application/x-www-form-urlencoded", forHTTPHeaderField: "Content-Type")

        URLSession.shared.dataTask(with: request) { data, response, error in
            DispatchQueue.main.async {
                isRequesting = false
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
                print("📦 Emergency request response:", json)

                if let success = json["success"] as? Bool, success == true {
                    DispatchQueue.main.async {
                        goToRequested = true
                    }
                } else {
                    let message = json["message"] as? String ?? "Request failed"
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

    // MARK: - Components

    func card<Content: View>(@ViewBuilder content: () -> Content) -> some View {
        VStack(alignment: .leading, spacing: 14) {
            content()
        }
        .padding()
        .background(Color.white.opacity(0.08))
        .cornerRadius(16)
    }

    func sectionTitle(_ text: String, icon: String) -> some View {
        HStack(spacing: 8) {
            Image(systemName: icon)
                .foregroundColor(.red)
            Text(text)
                .foregroundColor(.white)
                .font(.system(size: 15, weight: .semibold))
        }
    }

    func textField(_ title: String, _ placeholder: String, _ text: Binding<String>) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title)
                .foregroundColor(.gray)
                .font(.system(size: 13))
            TextField(placeholder, text: text)
                .foregroundColor(.white)
                .padding()
                .background(Color.white.opacity(0.1))
                .cornerRadius(10)
        }
    }

    func note(_ text: String) -> some View {
        HStack(alignment: .top) {
            Text("•")
                .foregroundColor(.gray)
            Text(text)
                .foregroundColor(.gray)
                .font(.system(size: 13))
        }
    }
}

// MARK: - Preview
struct EmergencyTransportView_Previews: PreviewProvider {
    static var previews: some View {
        EmergencyTransportView()
            .previewDevice("iPhone 14 Pro")
    }
}


