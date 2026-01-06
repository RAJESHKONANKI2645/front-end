//
//  contactsupport.swift
//  Agri Connect
//
//  Created by Mac-24 on 18/12/25.
//
import SwiftUI

struct ContactSupportView: View {

    private let supportNumber = "1-800-555-FARM"

    var body: some View {
        ZStack {
            // Background
            LinearGradient(
                gradient: Gradient(colors: [
                    Color(red: 14/255, green: 35/255, blue: 22/255),
                    Color(red: 10/255, green: 28/255, blue: 18/255)
                ]),
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()

            VStack {

                // MARK: - Header (Back arrow removed)
                HStack {
                    Spacer()

                    Text("Contact Support")
                        .foregroundColor(.white)
                        .font(.system(size: 17, weight: .semibold))

                    Spacer()
                }
                .padding()

                Spacer()

                // MARK: - Info Text
                Text("For immediate assistance, please call our 24/7 support line.")
                    .foregroundColor(.white.opacity(0.7))
                    .font(.system(size: 15))
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)

                Spacer().frame(height: 30)

                // MARK: - Phone Number Card
                HStack(spacing: 12) {
                    Image(systemName: "phone.fill")
                        .foregroundColor(.green)

                    Text(supportNumber)
                        .foregroundColor(.white)
                        .font(.system(size: 22, weight: .bold))
                }
                .padding()
                .frame(maxWidth: .infinity)
                .background(Color.white.opacity(0.08))
                .cornerRadius(16)
                .padding(.horizontal)

                Spacer().frame(height: 12)

                Text("Tap the button below to call.")
                    .foregroundColor(.white.opacity(0.6))
                    .font(.system(size: 13))

                Spacer()

                // MARK: - Call Button
                Button {
                    callSupport()
                } label: {
                    HStack {
                        Image(systemName: "phone.fill")
                        Text("Call Support Now")
                            .fontWeight(.semibold)
                    }
                    .foregroundColor(.black)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.green)
                    .cornerRadius(16)
                }
                .padding(.horizontal)
                .padding(.bottom, 20)
            }
        }
    }

    // MARK: - Call Action
    private func callSupport() {
        let digits = supportNumber
            .replacingOccurrences(of: "-", with: "")
            .replacingOccurrences(of: " ", with: "")

        if let url = URL(string: "tel://\(digits)"),
           UIApplication.shared.canOpenURL(url) {
            UIApplication.shared.open(url)
        } else {
            print("Call not supported on this device")
        }
    }
}

// MARK: - Preview
struct ContactSupportView_Previews: PreviewProvider {
    static var previews: some View {
        ContactSupportView()
            .previewDevice("iPhone 14 Pro")
    }
}

