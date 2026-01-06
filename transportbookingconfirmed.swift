//
//  transportbookingconfirmed.swift
//  Agri Connect
//
//  Created by Mac-24 on 18/12/25.
//
import SwiftUI

struct TransportBookingConfirmedView: View {

    // ✅ Proper way to go back to existing Home (TabView)
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            ZStack {

                // MARK: - Background
                LinearGradient(
                    gradient: Gradient(colors: [
                        Color(red: 15/255, green: 23/255, blue: 42/255),
                        Color(red: 10/255, green: 15/255, blue: 30/255)
                    ]),
                    startPoint: .top,
                    endPoint: .bottom
                )
                .ignoresSafeArea()

                VStack(spacing: 18) {

                    ScrollView {
                        VStack(spacing: 18) {

                            // MARK: - Success Card
                            card {
                                VStack(spacing: 14) {
                                    ZStack {
                                        Circle()
                                            .fill(Color.green.opacity(0.25))
                                            .frame(width: 80, height: 80)

                                        Image(systemName: "checkmark")
                                            .foregroundColor(.green)
                                            .font(.system(size: 32, weight: .bold))
                                    }

                                    Text("Booking Confirmed!")
                                        .foregroundColor(.white)
                                        .font(.system(size: 20, weight: .bold))

                                    Text("Your transport has been successfully booked.")
                                        .foregroundColor(.gray)
                                        .font(.system(size: 14))
                                        .multilineTextAlignment(.center)
                                }
                            }

                            // MARK: - Transport Details
                            card {
                                sectionTitle("Transport Details")

                                detailRow("Pickup Location", "hgfds")
                                detailRow("Drop Location", "fds")

                                HStack {
                                    detailRow("Date", "2022-03-02")
                                    Spacer()
                                    detailRow("Time", "02:03")
                                }

                                detailRow("Cargo Type", "fdsa")
                                detailRow("Estimated Weight (kg)", "333")
                                detailRow("Vehicle Type", "Medium Truck", highlight: true)
                            }

                            // MARK: - Price Summary
                            card {
                                sectionTitle("Price Summary")

                                priceRow("Base Fare", "₹1500")
                                priceRow("Service Fee", "₹50")

                                Divider().background(Color.white.opacity(0.1))

                                priceRow("Total", "₹1550", total: true)
                            }
                        }
                        .padding(.horizontal)
                    }

                    // MARK: - Buttons

                    NavigationLink {
                        BookingReceiptView()
                    } label: {
                        Text("View Booking Details")
                            .foregroundColor(.white)
                            .font(.system(size: 16, weight: .semibold))
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.green)
                            .cornerRadius(14)
                    }
                    .padding(.horizontal)

                    // ✅ FIXED: Return to Home (NO duplicate tabs)
                    Button {
                        dismiss()   // 👈 Goes back to existing AgriRentAppView
                    } label: {
                        Text("Return to Home")
                            .foregroundColor(.green)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .overlay(
                                RoundedRectangle(cornerRadius: 14)
                                    .stroke(Color.green, lineWidth: 1)
                            )
                    }
                    .padding(.horizontal)
                }
                .padding(.vertical)
            }
            .navigationBarBackButtonHidden(true)
        }
    }

    // MARK: - Components

    func card<Content: View>(@ViewBuilder content: () -> Content) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            content()
        }
        .padding()
        .background(Color.white.opacity(0.08))
        .cornerRadius(16)
    }

    func sectionTitle(_ text: String) -> some View {
        Text(text)
            .foregroundColor(.white)
            .font(.system(size: 16, weight: .semibold))
    }

    func detailRow(_ title: String, _ value: String, highlight: Bool = false) -> some View {
        HStack {
            Text(title)
                .foregroundColor(.gray)
                .font(.system(size: 14))
            Spacer()
            Text(value)
                .foregroundColor(highlight ? .green : .white)
                .font(.system(size: 14, weight: highlight ? .semibold : .regular))
        }
    }

    func priceRow(_ title: String, _ value: String, total: Bool = false) -> some View {
        HStack {
            Text(title)
                .foregroundColor(.gray)
            Spacer()
            Text(value)
                .foregroundColor(total ? .green : .white)
                .fontWeight(total ? .bold : .regular)
        }
    }
}

// MARK: - Preview
struct TransportBookingConfirmedView_Previews: PreviewProvider {
    static var previews: some View {
        TransportBookingConfirmedView()
            .previewDevice("iPhone 14 Pro")
    }
}
