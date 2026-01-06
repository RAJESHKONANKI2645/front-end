//
//  Equipmentdetails.swift
//  Agri Connect
//
//  Created by Mac-24 on 18/12/25.
//
import SwiftUI

// MARK: - EQUIPMENT DETAILS VIEW
struct EquipmentDetailsView: View {

    enum Tab {
        case home, equipment, messages, settings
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

                VStack(spacing: 16) {

                    // MARK: - Header (Back arrow removed)
                    HStack {
                        Text("Equipment Details")
                            .foregroundColor(.white)
                            .font(.system(size: 18, weight: .semibold))

                        Spacer()
                    }

                    ScrollView {
                        VStack(spacing: 16) {

                            // MARK: - Image
                            ZStack(alignment: .topTrailing) {
                                Image("john tractor")
                                    .resizable()
                                    .scaledToFill()
                                    .frame(height: 220)
                                    .clipped()
                                    .cornerRadius(16)

                                Text("Available")
                                    .font(.system(size: 12, weight: .semibold))
                                    .foregroundColor(.white)
                                    .padding(.horizontal, 12)
                                    .padding(.vertical, 6)
                                    .background(Color.green)
                                    .cornerRadius(20)
                                    .padding()
                            }

                            // MARK: - Title
                            VStack(alignment: .leading, spacing: 8) {
                                Text("John Deere 5075E Tractor")
                                    .foregroundColor(.white)
                                    .font(.system(size: 18, weight: .semibold))

                                Text("Tractor")
                                    .foregroundColor(.green)
                                    .font(.system(size: 13))
                                    .padding(.horizontal, 10)
                                    .padding(.vertical, 4)
                                    .background(Color.green.opacity(0.15))
                                    .cornerRadius(12)

                                HStack(spacing: 12) {
                                    ratingView()
                                    distanceView()
                                }
                            }

                            // MARK: - Pricing
                            card {
                                HStack {
                                    VStack(alignment: .leading) {
                                        Text("Rental Price")
                                            .foregroundColor(.gray)
                                        Text("₹2500 /day")
                                            .foregroundColor(.green)
                                            .font(.system(size: 18, weight: .bold))
                                    }
                                    Spacer()
                                    VStack(alignment: .leading) {
                                        Text("Weekly Rate")
                                            .foregroundColor(.gray)
                                        Text("₹15000")
                                            .foregroundColor(.white)
                                            .font(.system(size: 16, weight: .semibold))
                                    }
                                }
                            }

                            // MARK: - Specifications
                            card {
                                sectionHeader("Specifications")
                                specRow("Engine Power", "75 HP")
                                specRow("Fuel Type", "Diesel")
                                specRow("Transmission", "Manual")
                                specRow("Year", "2022")
                            }

                            // MARK: - Features
                            card {
                                sectionHeader("Features & Benefits")
                                feature("GPS Tracking System")
                                feature("Fuel Efficient")
                                feature("24/7 Support")
                                feature("Well Maintained")
                                feature("Insurance Included")
                                feature("Free Delivery (within 10km)")
                            }

                            // MARK: - Continue Button
                            NavigationLink {
                                BookEquipmentView()
                            } label: {
                                Text("Continue to Book")
                                    .foregroundColor(.white)
                                    .font(.system(size: 16, weight: .semibold))
                                    .frame(maxWidth: .infinity)
                                    .padding()
                                    .background(Color.green)
                                    .cornerRadius(14)
                            }
                        }
                    }
                }
                .padding()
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

    func sectionHeader(_ title: String) -> some View {
        Text(title)
            .foregroundColor(.white)
            .font(.system(size: 16, weight: .semibold))
    }

    func specRow(_ title: String, _ value: String) -> some View {
        HStack {
            Text(title).foregroundColor(.gray)
            Spacer()
            Text(value).foregroundColor(.white)
        }
    }

    func feature(_ text: String) -> some View {
        HStack {
            Image(systemName: "checkmark.circle.fill")
                .foregroundColor(.green)
            Text(text)
                .foregroundColor(.white)
        }
    }

    func ratingView() -> some View {
        HStack {
            Image(systemName: "star.fill").foregroundColor(.yellow)
            Text("4.8 (124 reviews)").foregroundColor(.gray)
        }
        .font(.system(size: 13))
    }

    func distanceView() -> some View {
        HStack {
            Image(systemName: "location.fill").foregroundColor(.gray)
            Text("2.5 km away").foregroundColor(.gray)
        }
        .font(.system(size: 13))
    }
}

// MARK: - PREVIEW
struct EquipmentDetailsView_Previews: PreviewProvider {
    static var previews: some View {
        EquipmentDetailsView()
            .previewDevice("iPhone 14 Pro")
    }
}
