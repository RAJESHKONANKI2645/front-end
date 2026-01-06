//
//  booktransport1.swift
//  Agri Connect
//
//  Created by Mac-24 on 18/12/25.
//
import SwiftUI

struct BookTransportView: View {

    // MARK: - Models
    enum VehicleType: String, CaseIterable, Identifiable {
        case small = "Small Vehicle"
        case medium = "Medium Truck"
        case large = "Large Truck"
        case trailer = "Trailer"

        var id: String { rawValue }

        var capacity: String {
            switch self {
            case .small: return "500 kg"
            case .medium: return "2 tons"
            case .large: return "5 tons"
            case .trailer: return "10+ tons"
            }
        }

        var price: Int {
            switch self {
            case .small: return 800
            case .medium: return 1500
            case .large: return 2500
            case .trailer: return 4000
            }
        }

        var icon: String {
            switch self {
            case .small: return "car.fill"
            case .medium: return "truck.box.fill"
            case .large: return "truck.fill"
            case .trailer: return "tractor"
            }
        }
    }

    enum Tab { case home, equipment, messages, settings }

    // MARK: - State
    @State private var selectedVehicle: VehicleType = .small
    @State private var pickupAddress = ""
    @State private var dropAddress = ""
    @State private var date = Date()
    @State private var time = Date()
    @State private var cargoType = ""
    @State private var weight = ""
    @State private var selectedTab: Tab = .equipment

    let serviceFee = 50

    var totalPrice: Int {
        selectedVehicle.price + serviceFee
    }

    var body: some View {
        NavigationStack {   // ✅ REQUIRED FOR NAVIGATION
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
                        Text("Book Transport")
                            .foregroundColor(.white)
                            .font(.system(size: 18, weight: .semibold))
                        Spacer()
                    }
                    .padding()

                    ScrollView {
                        VStack(spacing: 20) {

                            // MARK: - Vehicle Selection
                            VStack(alignment: .leading, spacing: 12) {
                                Text("Select Vehicle Type")
                                    .foregroundColor(.white)
                                    .font(.system(size: 16, weight: .semibold))

                                LazyVGrid(columns: [GridItem(), GridItem()], spacing: 14) {
                                    ForEach(VehicleType.allCases) { vehicle in
                                        vehicleCard(vehicle)
                                    }
                                }
                            }

                            // MARK: - Transport Details
                            card {
                                sectionTitle("Transport Details")

                                textField("Pickup Location", "Enter pickup address", $pickupAddress)
                                textField("Drop Location", "Enter drop address", $dropAddress)

                                HStack {
                                    datePickerField("Date", $date)
                                    timePickerField("Time", $time)
                                }

                                textField("Cargo Type", "e.g., Wheat, Vegetables", $cargoType)
                                textField("Estimated Weight (kg)", "Enter weight", $weight)
                            }

                            // MARK: - Price Summary
                            VStack(alignment: .leading, spacing: 8) {
                                Text("Price Summary")
                                    .foregroundColor(.white)
                                    .font(.system(size: 16, weight: .semibold))

                                priceRow("Base Fare", "₹\(selectedVehicle.price)")
                                priceRow("Service Fee", "₹\(serviceFee)")

                                Divider().background(Color.white.opacity(0.1))

                                priceRow("Total", "₹\(totalPrice)", total: true)
                            }
                            .padding()
                        }
                        .padding(.horizontal)
                    }

                    // MARK: - Confirm Button (✅ Navigation Added)
                    NavigationLink {
                        TransportBookingConfirmedView()
                    } label: {
                        Text("Confirm Booking")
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

    // MARK: - Vehicle Card
    func vehicleCard(_ vehicle: VehicleType) -> some View {
        Button {
            selectedVehicle = vehicle
        } label: {
            VStack(alignment: .leading, spacing: 8) {
                Image(systemName: vehicle.icon)
                    .foregroundColor(.green)
                    .font(.system(size: 22))

                Text(vehicle.rawValue)
                    .foregroundColor(.white)
                    .font(.system(size: 14, weight: .semibold))

                Text(vehicle.capacity)
                    .foregroundColor(.gray)
                    .font(.system(size: 12))

                Text("₹\(vehicle.price)")
                    .foregroundColor(.green)
                    .font(.system(size: 14, weight: .bold))
            }
            .padding()
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(
                RoundedRectangle(cornerRadius: 14)
                    .fill(Color.white.opacity(0.08))
                    .overlay(
                        RoundedRectangle(cornerRadius: 14)
                            .stroke(
                                selectedVehicle == vehicle ? Color.blue : Color.clear,
                                lineWidth: 2
                            )
                    )
            )
        }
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

    func sectionTitle(_ text: String) -> some View {
        Text(text)
            .foregroundColor(.white)
            .font(.system(size: 15, weight: .semibold))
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

    func datePickerField(_ title: String, _ date: Binding<Date>) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title)
                .foregroundColor(.gray)
                .font(.system(size: 13))
            DatePicker("", selection: date, displayedComponents: .date)
                .labelsHidden()
                .accentColor(.green)
        }
    }

    func timePickerField(_ title: String, _ time: Binding<Date>) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title)
                .foregroundColor(.gray)
                .font(.system(size: 13))
            DatePicker("", selection: time, displayedComponents: .hourAndMinute)
                .labelsHidden()
                .accentColor(.green)
        }
    }

    func priceRow(_ title: String, _ value: String, total: Bool = false) -> some View {
        HStack {
            Text(title)
                .foregroundColor(.gray)
            Spacer()
            Text(value)
                .foregroundColor(total ? .blue : .white)
                .fontWeight(total ? .bold : .regular)
        }
    }
}

// MARK: - Preview
struct BookTransportView_Previews: PreviewProvider {
    static var previews: some View {
        BookTransportView()
            .previewDevice("iPhone 14 Pro")
    }
}


