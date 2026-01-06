//
//  topequipment.swift
//  Agri Connect
//
//  Created by Mac-24 on 18/12/25.
//
import SwiftUI

// MARK: - TOP EQUIPMENT ROOT VIEW (NO TAB BAR)
struct TopEquipmentRootView: View {
    var body: some View {
        NavigationStack {
            TopEquipmentView()
        }
    }
}

// MARK: - TOP EQUIPMENT VIEW
struct TopEquipmentView: View {

    var body: some View {
        ZStack {

            LinearGradient(
                gradient: Gradient(colors: [
                    Color(red: 16/255, green: 24/255, blue: 40/255),
                    Color(red: 10/255, green: 16/255, blue: 28/255)
                ]),
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()

            VStack(spacing: 0) {

                // MARK: - Header
                HStack {
                    NavigationLink {
                        AgriRentAppView()
                            .navigationBarBackButtonHidden(true) // ✅ FIX
                    } label: {
                        Image(systemName: "chevron.left")
                            .foregroundColor(.white)
                    }

                    HStack(spacing: 6) {
                        Image(systemName: "chart.line.uptrend.xyaxis")
                            .foregroundColor(.green)

                        Text("Top Equipment")
                            .foregroundColor(.white)
                            .font(.system(size: 17, weight: .semibold))
                    }

                    Spacer()
                }
                .padding()

                // MARK: - Content
                ScrollView {
                    VStack(spacing: 16) {

                        // Info Banner
                        HStack(spacing: 10) {
                            Image(systemName: "star.fill")
                                .foregroundColor(.green)

                            Text("Highest rated and most booked equipment by farmers across Maharashtra")
                                .foregroundColor(.white)
                                .font(.system(size: 13))

                            Spacer()
                        }
                        .padding()
                        .background(Color.green.opacity(0.25))
                        .cornerRadius(12)
                        .padding(.horizontal)

                        equipmentCard(
                            badge: "#1 Most Popular",
                            name: "John Deere 5075E Tractor",
                            category: "Tractor",
                            rating: "4.9",
                            location: "Pune, Maharashtra",
                            price: "₹2500"
                        )

                        equipmentCard(
                            badge: "#2 Top Rated",
                            name: "Combine Harvester CH450",
                            category: "Harvester",
                            rating: "4.8",
                            location: "Satara, Maharashtra",
                            price: "₹5500"
                        )

                        equipmentCard(
                            badge: "#3 Best Value",
                            name: "Mahindra 575 DI Tractor",
                            category: "Tractor",
                            rating: "4.7",
                            location: "Nashik, Maharashtra",
                            price: "₹2200"
                        )

                        equipmentCard(
                            badge: "#4 Trending",
                            name: "Rotavator Pro RT-300",
                            category: "Soil Equipment",
                            rating: "4.8",
                            location: "Pune, Maharashtra",
                            price: "₹1800"
                        )
                    }
                    .padding(.bottom, 24)
                }
            }
        }
        .navigationBarHidden(true)
    }

    // MARK: - Equipment Card
    func equipmentCard(
        badge: String,
        name: String,
        category: String,
        rating: String,
        location: String,
        price: String
    ) -> some View {

        VStack(alignment: .leading, spacing: 12) {

            ZStack(alignment: .topLeading) {
                Rectangle()
                    .fill(Color.white.opacity(0.12))
                    .frame(height: 170)

                Text(badge)
                    .foregroundColor(.white)
                    .font(.system(size: 12, weight: .semibold))
                    .padding(.horizontal, 12)
                    .padding(.vertical, 6)
                    .background(Color.green)
                    .cornerRadius(12)
                    .padding(10)
            }

            Text(name)
                .foregroundColor(.white)
                .font(.system(size: 16, weight: .semibold))

            Text(category)
                .foregroundColor(.green)
                .font(.system(size: 12))
                .padding(.horizontal, 8)
                .padding(.vertical, 4)
                .background(Color.green.opacity(0.2))
                .cornerRadius(8)

            HStack {
                Label(rating, systemImage: "star.fill")
                    .foregroundColor(.yellow)

                Spacer()

                Label(location, systemImage: "location.fill")
                    .foregroundColor(.gray)
                    .font(.system(size: 12))
            }

            HStack {
                Text("\(price) /day")
                    .foregroundColor(.green)
                    .font(.system(size: 16, weight: .bold))

                Spacer()

                NavigationLink {
                    EquipmentDetailsView()
                } label: {
                    Text("Book Now")
                        .foregroundColor(.black)
                        .padding(.horizontal, 20)
                        .padding(.vertical, 10)
                        .background(Color.green)
                        .cornerRadius(12)
                }
            }
        }
        .padding()
        .background(Color.white.opacity(0.06))
        .cornerRadius(18)
        .padding(.horizontal)
    }
}

// MARK: - PREVIEW
struct TopEquipmentRootView_Previews: PreviewProvider {
    static var previews: some View {
        TopEquipmentRootView()
            .previewDevice("iPhone 14 Pro")
            .preferredColorScheme(.dark)
    }
}
