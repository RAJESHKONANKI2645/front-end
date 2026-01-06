//
//  bookingconfirmed.swift
//  Agri Connect
//
//  Created by Mac-24 on 18/12/25.
//
import SwiftUI

struct BookingConfirmedView: View {

    // MARK: - Tabs
    enum Tab {
        case home, equipment, messages, settings
    }

    // MARK: - Data passed from ConfirmBookingView
    let startDate: Date
    let endDate: Date
    let pickupTime: Date
    let deliveryAddress: String
    let contactName: String
    let contactPhone: String
    let rentalDays: Int
    let totalAmount: Int
    let bookingId: Int
    
    // Computed properties for display
    private var dateFormatter: DateFormatter {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        return formatter
    }
    
    private var timeFormatter: DateFormatter {
        let formatter = DateFormatter()
        formatter.dateFormat = "HH:mm"
        return formatter
    }
    
    private var rentalPeriodText: String {
        "\(dateFormatter.string(from: startDate)) to \(dateFormatter.string(from: endDate))\n\(rentalDays) day • Pickup: \(timeFormatter.string(from: pickupTime))"
    }
    
    private var contactText: String {
        if contactName.isEmpty && contactPhone.isEmpty {
            return "-"
        } else if contactName.isEmpty {
            return contactPhone
        } else if contactPhone.isEmpty {
            return contactName
        }
        return "\(contactName) • \(contactPhone)"
    }

    @State private var selectedTab: Tab = .equipment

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

                VStack {

                    ScrollView {
                        VStack(spacing: 18) {

                            // MARK: - Success Icon
                            ZStack {
                                Circle()
                                    .fill(Color.green)
                                    .frame(width: 90, height: 90)
                                    .shadow(color: Color.green.opacity(0.6), radius: 20)

                                Image(systemName: "checkmark")
                                    .foregroundColor(.white)
                                    .font(.system(size: 36, weight: .bold))
                            }

                            // MARK: - Title
                            Text("Booking Confirmed!")
                                .foregroundColor(.white)
                                .font(.system(size: 22, weight: .bold))

                            Text("Your equipment rental has been successfully booked")
                                .foregroundColor(.gray)
                                .font(.system(size: 14))
                                .multilineTextAlignment(.center)

                            // MARK: - Booking ID
                            card {
                                Text("Booking ID")
                                    .foregroundColor(.gray)
                                    .font(.system(size: 13))

                                Text("BK\(bookingId)")
                                    .foregroundColor(.green)
                                    .font(.system(size: 18, weight: .bold))
                            }

                            // MARK: - Equipment Details
                            card {
                                HStack {
                                    Image("john tractor")
                                        .resizable()
                                        .scaledToFill()
                                        .frame(width: 60, height: 60)
                                        .cornerRadius(10)

                                    VStack(alignment: .leading, spacing: 4) {
                                        Text("John Deere 5075E Tractor")
                                            .foregroundColor(.white)
                                            .font(.system(size: 15, weight: .semibold))
                                        Text("Tractor")
                                            .foregroundColor(.gray)
                                            .font(.system(size: 13))
                                    }
                                    Spacer()
                                }

                                Divider().background(Color.white.opacity(0.1))

                                detailRow(
                                    "calendar",
                                    "Rental Period",
                                    rentalPeriodText
                                )

                                detailRow("location", "Delivery Address", deliveryAddress.isEmpty ? "-" : deliveryAddress)
                                detailRow("person", "Contact", contactText)
                            }

                            // MARK: - Payment Summary
                            VStack(alignment: .leading, spacing: 8) {
                                Text("Payment Summary")
                                    .foregroundColor(.white)
                                    .font(.system(size: 16, weight: .semibold))

                                priceRow("Total Paid", "₹\(totalAmount)", total: true)
                                priceRow(
                                    "Security Deposit (Due on Delivery)",
                                    "₹2000",
                                    highlight: true
                                )
                            }
                            .padding()

                            // MARK: - Important Information
                            card {
                                Text("Important Information")
                                    .foregroundColor(.blue)
                                    .font(.system(size: 15, weight: .semibold))

                                infoBullet("Equipment owner will contact you 24 hours before delivery")
                                infoBullet("Security deposit will be collected on delivery")
                                infoBullet("Keep your phone accessible for updates")
                                infoBullet("Deposit refunded within 48 hours after return")
                            }

                            // MARK: - Action Buttons

                            // Download Receipt
                            NavigationLink {
                                ReceiptDownloadedView()
                            } label: {
                                Label("Download Receipt", systemImage: "arrow.down.circle")
                                    .foregroundColor(.green)
                                    .frame(maxWidth: .infinity)
                                    .padding()
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 14)
                                            .stroke(Color.green, lineWidth: 1)
                                    )
                            }
                        }
                        .padding()
                    }
                }
            }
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

    func detailRow(_ icon: String, _ title: String, _ value: String) -> some View {
        HStack(alignment: .top, spacing: 10) {
            Image(systemName: icon)
                .foregroundColor(.green)
            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .foregroundColor(.gray)
                    .font(.system(size: 13))
                Text(value)
                    .foregroundColor(.white)
                    .font(.system(size: 14))
            }
        }
    }

    func priceRow(
        _ title: String,
        _ value: String,
        highlight: Bool = false,
        total: Bool = false
    ) -> some View {
        HStack {
            Text(title)
                .foregroundColor(highlight ? .orange : .gray)
            Spacer()
            Text(value)
                .foregroundColor(total ? .green : .white)
                .fontWeight(total ? .bold : .regular)
        }
    }

    func infoBullet(_ text: String) -> some View {
        HStack(alignment: .top) {
            Text("•")
                .foregroundColor(.gray)
            Text(text)
                .foregroundColor(.gray)
                .font(.system(size: 13))
        }
    }
}

//
// MARK: - Preview
//
struct BookingConfirmedView_Previews: PreviewProvider {
    static var previews: some View {
        BookingConfirmedView(
            startDate: Date(),
            endDate: Date().addingTimeInterval(86400),
            pickupTime: Date(),
            deliveryAddress: "123 Main Street, City",
            contactName: "John Doe",
            contactPhone: "9876543210",
            rentalDays: 1,
            totalAmount: 2800,
            bookingId: 12345
        )
        .previewDevice("iPhone 14 Pro")
    }
}

