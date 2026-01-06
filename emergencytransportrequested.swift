//
//  emergencytransportrequested.swift
//  Agri Connect
//
//  Created by Mac-24 on 18/12/25.
//
import SwiftUI

struct EmergencyTransportRequestedView: View {

    // ✅ This dismisses the current screen instead of pushing AgriRentAppView again
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            ZStack {

                // MARK: - Background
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

                    // MARK: - Top spacing
                    Spacer().frame(height: 40)

                    Spacer()

                    // MARK: - Success Icon
                    ZStack {
                        Circle()
                            .fill(Color.green.opacity(0.25))
                            .frame(width: 110, height: 110)

                        Image(systemName: "checkmark")
                            .foregroundColor(.green)
                            .font(.system(size: 42, weight: .bold))
                    }

                    // MARK: - Title
                    Text("Emergency Transport\nRequested!")
                        .foregroundColor(.white)
                        .font(.system(size: 26, weight: .bold))
                        .multilineTextAlignment(.center)
                        .padding(.top, 20)

                    Spacer().frame(height: 30)

                    // MARK: - Confirmation Info
                    infoBlock("Confirmation #", "YK78-29N-9X")
                    infoBlock("Estimated Arrival", "35–45 Minutes")

                    Divider()
                        .background(Color.white.opacity(0.15))
                        .padding(.vertical, 16)

                    // MARK: - Transport Details
                    VStack(alignment: .leading, spacing: 14) {

                        Text("Transport Details")
                            .foregroundColor(.green)
                            .font(.system(size: 16, weight: .semibold))

                        detailRow(
                            icon: "location.fill",
                            title: "Pickup",
                            value: "Green Valley, Field 4B"
                        )

                        detailRow(
                            icon: "flag.fill",
                            title: "Destination",
                            value: "Johnson’s Farm & Co."
                        )
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)

                    Spacer()

                    // MARK: - Done Button (✅ FIXED)
                    Button {
                        dismiss()   // 👈 GOES BACK TO EXISTING AgriRentAppView
                    } label: {
                        Text("Done")
                            .foregroundColor(.black)
                            .font(.system(size: 16, weight: .semibold))
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.green)
                            .cornerRadius(16)
                    }

                    // MARK: - Contact Support
                    NavigationLink {
                        ContactSupportView()
                    } label: {
                        Text("Contact Support")
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.green.opacity(0.25))
                            .cornerRadius(16)
                    }
                    .padding(.top, 10)
                }
                .padding()
            }
            .navigationBarBackButtonHidden(true)
        }
    }

    // MARK: - Components

    func infoBlock(_ title: String, _ value: String) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title)
                .foregroundColor(.green)
                .font(.system(size: 14))

            Text(value)
                .foregroundColor(.white)
                .font(.system(size: 16, weight: .semibold))
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    func detailRow(icon: String, title: String, value: String) -> some View {
        HStack(alignment: .top, spacing: 10) {
            Image(systemName: icon)
                .foregroundColor(.green)
                .font(.system(size: 16))

            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .foregroundColor(.green)
                    .font(.system(size: 13))

                Text(value)
                    .foregroundColor(.white)
                    .font(.system(size: 15))
            }
        }
    }
}

// MARK: - Preview
struct EmergencyTransportRequestedView_Previews: PreviewProvider {
    static var previews: some View {
        EmergencyTransportRequestedView()
            .previewDevice("iPhone 14 Pro")
    }
}
