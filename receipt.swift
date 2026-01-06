//
//  receipt.swift
//  Agri Connect
//
//  Created by Mac-24 on 18/12/25.
//
import SwiftUI

struct ReceiptView: View {

    @Environment(\.dismiss) private var dismiss
    @State private var goToHome = false

    var body: some View {
        NavigationStack {
            ZStack {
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
                        Spacer()

                        Text("Receipt")
                            .foregroundColor(.white)
                            .font(.system(size: 18, weight: .semibold))

                        Spacer()
                    }
                    .padding()

                    ScrollView {
                        VStack(alignment: .leading, spacing: 20) {

                            // MARK: - Title
                            VStack(alignment: .leading, spacing: 8) {
                                Text("Booking Confirmed!")
                                    .foregroundColor(.white)
                                    .font(.system(size: 22, weight: .bold))

                                Text("Your booking is confirmed and you'll receive a notification when the equipment is ready for pickup.")
                                    .foregroundColor(.gray)
                                    .font(.system(size: 14))
                            }

                            infoSection("Booking ID", "BKTKTMSPE7Y")
                            infoSection("Equipment", "John Deere 5075E Tractor")

                            // MARK: - Rental Period
                            VStack(alignment: .leading, spacing: 8) {
                                sectionTitle("Rental Period")
                                Text("2004-04-03 to 2004-05-02")
                                    .foregroundColor(.white)
                                Text("1 day")
                                    .foregroundColor(.gray)
                                Text("Pickup: 09:00")
                                    .foregroundColor(.gray)
                            }

                            infoSection("Delivery Address", "zxvb")
                            infoSection("Contact", "dfb7654")

                            // MARK: - Payment Summary
                            VStack(alignment: .leading, spacing: 8) {
                                sectionTitle("Payment Summary")
                                Text("Total Paid ₹2800")
                                    .foregroundColor(.white)
                                Text("Security Deposit ₹2000")
                                    .foregroundColor(.gray)
                            }

                            // MARK: - Important Information
                            VStack(alignment: .leading, spacing: 8) {
                                sectionTitle("Important Information")
                                Text("Please bring a valid ID and your booking confirmation for pickup. Ensure to inspect the equipment thoroughly before leaving the rental location.")
                                    .foregroundColor(.gray)
                                    .font(.system(size: 14))
                            }

                            // MARK: - Back to Home
                            Button {
                                goToHome = true
                            } label: {
                                Text("Back to Home")
                                    .foregroundColor(.white)
                                    .frame(maxWidth: .infinity)
                                    .padding()
                                    .background(Color.white.opacity(0.08))
                                    .cornerRadius(14)
                            }
                            .padding(.top, 10)
                        }
                        .padding()
                    }

                    // Navigation trigger (hidden)
                    NavigationLink(
                        destination: AgriRentAppView()
                            .navigationBarBackButtonHidden(true),
                        isActive: $goToHome
                    ) {
                        EmptyView()
                    }
                }
            }
        }
    }

    // MARK: - Components

    func sectionTitle(_ text: String) -> some View {
        Text(text)
            .foregroundColor(.white)
            .font(.system(size: 16, weight: .semibold))
    }

    func infoSection(_ title: String, _ value: String) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            sectionTitle(title)
            Text(value)
                .foregroundColor(.white)
        }
    }
}

// MARK: - Preview
struct ReceiptView_Previews: PreviewProvider {
    static var previews: some View {
        ReceiptView()
            .previewDevice("iPhone 14 Pro")
    }
}
