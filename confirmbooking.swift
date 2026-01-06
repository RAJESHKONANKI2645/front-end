//
//  confirmbooking.swift
//  Agri Connect
//
//  Created by Mac-24 on 18/12/25.
//
import SwiftUI

struct ConfirmBookingView: View {

    enum PaymentMethod {
        case upi
    }

    // MARK: - Data passed from BookEquipmentView
    let startDate: Date
    let endDate: Date
    let pickupTime: Date
    let deliveryAddress: String
    let contactName: String
    let contactPhone: String
    let rentalDays: Int
    let totalAmount: Int
    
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
        "\(dateFormatter.string(from: startDate)) to \(dateFormatter.string(from: endDate))"
    }
    
    private var pickupTimeText: String {
        timeFormatter.string(from: pickupTime)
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

    @State private var selectedPayment: PaymentMethod = .upi
    @State private var isBooking = false
    @State private var showAlert = false
    @State private var alertMessage = ""
    @State private var goToConfirmed = false
    @State private var bookingId: Int = 0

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

                    // MARK: - Header
                    HStack {
                        Text("Confirm Booking")
                            .foregroundColor(.white)
                            .font(.system(size: 18, weight: .semibold))

                        Spacer()
                    }
                    .padding()

                    ScrollView {
                        VStack(spacing: 16) {

                            // MARK: - Equipment Card
                            card {
                                HStack {
                                    Image("john tracto")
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
                                        Text("₹2500 /day × \(rentalDays) days")
                                            .foregroundColor(.green)
                                            .font(.system(size: 13, weight: .bold))
                                    }
                                    Spacer()
                                }
                            }

                            // MARK: - Booking Details
                            card {
                                sectionTitle("Booking Details")

                                detailRow("calendar", "Rental Period", rentalPeriodText)
                                detailRow("clock", "Pickup", pickupTimeText)
                                detailRow(
                                    "location",
                                    "Delivery Address",
                                    deliveryAddress.isEmpty ? "-" : deliveryAddress
                                )
                                detailRow("person", "Contact", contactText)
                            }

                            // MARK: - Payment Method (ONLY UPI)
                            card {
                                sectionTitle("Payment Method")

                                paymentRow(
                                    title: "UPI",
                                    subtitle: "PhonePe, GPay, Paytm",
                                    method: .upi
                                )
                            }

                            // MARK: - Payment Summary
                            VStack(alignment: .leading, spacing: 10) {
                                Text("Payment Summary")
                                    .foregroundColor(.white)
                                    .font(.system(size: 16, weight: .semibold))

                                priceRow("Equipment Rental", "₹2500")
                                priceRow("Delivery Fee", "₹200")
                                priceRow("Service Fee", "₹100")

                                Divider().background(Color.white.opacity(0.1))

                                priceRow("Amount to Pay Now", "₹2800", total: true)
                                priceRow(
                                    "Security Deposit (Pay on Delivery)",
                                    "₹2000",
                                    highlight: true
                                )
                            }
                            .padding()

                            // MARK: - Terms
                            (
                                Text("By confirming, you agree to our ")
                                    .foregroundColor(.gray)
                                +
                                Text("Terms & Conditions")
                                    .foregroundColor(.green)
                                +
                                Text(" and ")
                                    .foregroundColor(.gray)
                                +
                                Text("Cancellation Policy")
                                    .foregroundColor(.green)
                            )
                            .font(.system(size: 12))
                        }
                    }

                    // Hidden NavigationLink for programmatic navigation
                    NavigationLink(
                        destination: BookingConfirmedView(
                            startDate: startDate,
                            endDate: endDate,
                            pickupTime: pickupTime,
                            deliveryAddress: deliveryAddress,
                            contactName: contactName,
                            contactPhone: contactPhone,
                            rentalDays: rentalDays,
                            totalAmount: totalAmount,
                            bookingId: bookingId
                        ),
                        isActive: $goToConfirmed
                    ) {
                        EmptyView()
                    }
                    .hidden()

                    // MARK: - Pay Button with API
                    Button(action: submitBooking) {
                        HStack {
                            Spacer()
                            if isBooking {
                                ProgressView()
                                    .tint(.white)
                            } else {
                                Text("Pay ₹\(totalAmount) & Confirm")
                                    .foregroundColor(.white)
                                    .font(.system(size: 16, weight: .semibold))
                            }
                            Spacer()
                        }
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.green)
                        .cornerRadius(14)
                    }
                    .disabled(isBooking)
                    .padding()
                }
            }
            .alert("Booking", isPresented: $showAlert) {
                Button("OK", role: .cancel) { }
            } message: {
                Text(alertMessage)
            }
        }
    }

    // MARK: - Submit Booking API
    private func submitBooking() {
        isBooking = true

        let email = UserDefaults.standard.string(forKey: "userEmail") ?? ""

        guard let url = URL(string: "http://localhost/agrirent/harvester_booking.php") else {
            isBooking = false
            alertMessage = "Invalid server URL"
            showAlert = true
            return
        }

        var request = URLRequest(url: url)
        request.httpMethod = "POST"

        // Format dates
        let startDateStr = dateFormatter.string(from: startDate)
        let endDateStr = dateFormatter.string(from: endDate)
        let pickupTimeStr = timeFormatter.string(from: pickupTime)

        let postData = "equipment_id=1&user_email=\(email)&start_date=\(startDateStr)&end_date=\(endDateStr)&pickup_time=\(pickupTimeStr)&delivery_address=\(deliveryAddress)&contact_name=\(contactName)&contact_phone=\(contactPhone)"
        
        request.httpBody = postData.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed)?.data(using: .utf8)
        request.setValue("application/x-www-form-urlencoded", forHTTPHeaderField: "Content-Type")

        URLSession.shared.dataTask(with: request) { data, response, error in
            DispatchQueue.main.async {
                isBooking = false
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
                print("📦 Booking response:", json)

                if let success = json["success"] as? Bool, success == true {
                    let id = json["booking_id"] as? Int ?? 0
                    DispatchQueue.main.async {
                        bookingId = id
                        goToConfirmed = true
                    }
                } else {
                    let message = json["message"] as? String ?? "Booking failed"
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
        VStack(alignment: .leading, spacing: 12) {
            content()
        }
        .padding()
        .background(Color.white.opacity(0.08))
        .cornerRadius(16)
    }

    func sectionTitle(_ title: String) -> some View {
        Text(title)
            .foregroundColor(.white)
            .font(.system(size: 15, weight: .semibold))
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

    func paymentRow(
        title: String,
        subtitle: String,
        method: PaymentMethod
    ) -> some View {
        Button {
            selectedPayment = method
        } label: {
            HStack {
                VStack(alignment: .leading) {
                    Text(title)
                        .foregroundColor(.white)
                    Text(subtitle)
                        .foregroundColor(.gray)
                        .font(.system(size: 12))
                }
                Spacer()
                Image(systemName: "checkmark.circle.fill")
                    .foregroundColor(.green)
            }
            .padding()
            .background(Color.green.opacity(0.15))
            .cornerRadius(12)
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
}

// MARK: - Preview
struct ConfirmBookingView_Previews: PreviewProvider {
    static var previews: some View {
        ConfirmBookingView(
            startDate: Date(),
            endDate: Date().addingTimeInterval(86400),
            pickupTime: Date(),
            deliveryAddress: "123 Main Street, City",
            contactName: "John Doe",
            contactPhone: "9876543210",
            rentalDays: 1,
            totalAmount: 2800
        )
        .previewDevice("iPhone 14 Pro")
    }
}
