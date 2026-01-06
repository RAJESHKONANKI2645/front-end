//
//  trasportbookingreceipt.swift
//  Agri Connect
//
//  Created by Mac-24 on 18/12/25.
//
import SwiftUI

struct BookingReceiptView: View {

    var body: some View {
        ZStack {
            // Background
            LinearGradient(
                gradient: Gradient(colors: [
                    Color(red: 14/255, green: 32/255, blue: 22/255),
                    Color(red: 10/255, green: 24/255, blue: 16/255)
                ]),
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()

            VStack(alignment: .leading, spacing: 22) {

                // MARK: - Header (Back arrow removed)
                HStack {
                    Spacer()

                    Text("Booking Receipt")
                        .foregroundColor(.white)
                        .font(.system(size: 17, weight: .semibold))

                    Spacer()
                }

                // MARK: - Title
                Text("Booking Confirmed!")
                    .foregroundColor(.white)
                    .font(.system(size: 22, weight: .bold))
                    .padding(.top, 8)

                // MARK: - Receipt Details
                receiptRow("Farm A", "Pickup Location")
                receiptRow("Warehouse B", "Drop Location")
                receiptRow("2024-07-20", "Date")
                receiptRow("10:00 AM", "Time")
                receiptRow("Wheat", "Cargo Type")
                receiptRow("5000 kg", "Estimated Weight")
                receiptRow("Truck", "Vehicle Type")

                // MARK: - Price Summary
                Text("Price Summary")
                    .foregroundColor(.white)
                    .font(.system(size: 18, weight: .semibold))
                    .padding(.top, 10)

                receiptRow("₹ 15,000", "Base Fare")
                receiptRow("₹ 500", "Service Fee")
                receiptRow("₹ 15,500", "Total Amount", highlight: true)

                Spacer()
            }
            .padding()
        }
    }

    // MARK: - Receipt Row
    func receiptRow(_ value: String, _ label: String, highlight: Bool = false) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(value)
                .foregroundColor(highlight ? .green : .white)
                .font(.system(size: highlight ? 18 : 16, weight: highlight ? .bold : .regular))

            Text(label)
                .foregroundColor(.green.opacity(0.7))
                .font(.system(size: 13))
        }
    }
}

// MARK: - Preview
struct BookingReceiptView_Previews: PreviewProvider {
    static var previews: some View {
        BookingReceiptView()
            .previewDevice("iPhone 14 Pro")
    }
}


