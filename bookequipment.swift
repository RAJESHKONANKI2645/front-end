//
//  bookequipment.swift
//  Agri Connect
//
//  Created by Mac-24 on 18/12/25.
//
import SwiftUI

struct BookEquipmentView: View {

    // MARK: - Rental State
    @State private var startDate = Date()
    @State private var endDate = Date()
    @State private var pickupTime = Date()

    // MARK: - User Inputs
    @State private var address = ""
    @State private var fullName = ""
    @State private var phone = ""
    @State private var purpose = ""

    // MARK: - Pricing
    let dailyPrice = 2500
    let deliveryFee = 200
    let serviceFee = 100
    let securityDeposit = 2000

    var rentalDays: Int {
        max(Calendar.current.dateComponents([.day], from: startDate, to: endDate).day ?? 0, 1)
    }

    var totalAmount: Int {
        (dailyPrice * rentalDays) + deliveryFee + serviceFee
    }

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

                    // MARK: - Header (Back arrow removed)
                    HStack {
                        Text("Book Equipment")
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

                                    VStack(alignment: .leading) {
                                        Text("John Deere 5075E Tractor")
                                            .foregroundColor(.white)
                                            .font(.system(size: 15, weight: .semibold))
                                        Text("Tractor")
                                            .foregroundColor(.gray)
                                            .font(.system(size: 13))
                                        Text("₹2500 /day")
                                            .foregroundColor(.green)
                                            .font(.system(size: 14, weight: .bold))
                                    }
                                    Spacer()
                                }
                            }

                            // MARK: - Rental Period
                            card {
                                sectionTitle("Rental Period", icon: "calendar")

                                HStack {
                                    dateField("Start Date", $startDate)
                                    dateField("End Date", $endDate)
                                }

                                timeField("Pickup Time", $pickupTime)

                                Text("\(rentalDays) day rental period")
                                    .foregroundColor(.green)
                                    .padding()
                                    .frame(maxWidth: .infinity)
                                    .background(Color.green.opacity(0.15))
                                    .cornerRadius(10)
                            }

                            // MARK: - Delivery Details
                            card {
                                sectionTitle("Delivery Details", icon: "location")

                                textField("Delivery Address", "Enter full delivery address", $address)

                                infoRow("Free delivery within 10km. Additional charges apply beyond.")
                            }

                            // MARK: - Contact Information
                            card {
                                sectionTitle("Contact Information", icon: "person")

                                textField("Full Name", "Enter your name", $fullName)
                                textField("Phone Number", "Enter phone number", $phone)
                        
                            }

                            // MARK: - Price Summary
                            VStack(alignment: .leading, spacing: 8) {
                                Text("Price Summary")
                                    .foregroundColor(.white)
                                    .font(.system(size: 16, weight: .semibold))

                                priceRow("Rental (\(rentalDays) day)", "₹\(dailyPrice * rentalDays)")
                                priceRow("Delivery Fee", "₹\(deliveryFee)")
                                priceRow("Service Fee", "₹\(serviceFee)")
                                priceRow("Security Deposit (Refundable)", "₹\(securityDeposit)", highlight: true)

                                Divider().background(Color.white.opacity(0.1))

                                priceRow("Total Amount", "₹\(totalAmount)", total: true)

                                Text("+ ₹\(securityDeposit) refundable security deposit")
                                    .foregroundColor(.gray)
                                    .font(.system(size: 12))
                            }
                            .padding()
                        }
                    }

                    // MARK: - Continue Button
                    NavigationLink {
                        ConfirmBookingView(
                            startDate: startDate,
                            endDate: endDate,
                            pickupTime: pickupTime,
                            deliveryAddress: address,
                            contactName: fullName,
                            contactPhone: phone,
                            rentalDays: rentalDays,
                            totalAmount: totalAmount
                        )
                    } label: {
                        Text("Continue to Confirmation")
                            .foregroundColor(.white)
                            .font(.system(size: 16, weight: .semibold))
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.green)
                            .cornerRadius(14)
                    }
                    .padding()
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

    func sectionTitle(_ title: String, icon: String) -> some View {
        HStack {
            Image(systemName: icon)
                .foregroundColor(.green)
            Text(title)
                .foregroundColor(.white)
                .font(.system(size: 15, weight: .semibold))
        }
    }

    func dateField(_ title: String, _ date: Binding<Date>) -> some View {
        VStack(alignment: .leading) {
            Text(title).foregroundColor(.gray)
            DatePicker("", selection: date, displayedComponents: .date)
                .labelsHidden()
                .accentColor(.green)
        }
    }

    func timeField(_ title: String, _ time: Binding<Date>) -> some View {
        VStack(alignment: .leading) {
            Text(title).foregroundColor(.gray)
            DatePicker("", selection: time, displayedComponents: .hourAndMinute)
                .labelsHidden()
                .accentColor(.green)
        }
    }

    func textField(_ title: String, _ placeholder: String, _ text: Binding<String>) -> some View {
        VStack(alignment: .leading) {
            Text(title).foregroundColor(.gray)
            TextField(placeholder, text: text)
                .foregroundColor(.white)
                .padding()
                .background(Color.white.opacity(0.1))
                .cornerRadius(10)
        }
    }

    func infoRow(_ text: String) -> some View {
        HStack {
            Image(systemName: "info.circle")
            Text(text)
            Spacer()
        }
        .foregroundColor(.gray)
        .padding()
        .background(Color.blue.opacity(0.15))
        .cornerRadius(10)
    }

    func priceRow(_ title: String, _ value: String, highlight: Bool = false, total: Bool = false) -> some View {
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
struct BookEquipmentView_Previews: PreviewProvider {
    static var previews: some View {
        BookEquipmentView()
            .previewDevice("iPhone 14 Pro")
    }
}
