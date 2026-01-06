//
//  rentequipment.swift
//  Agri Connect
//
//  Created by Mac-24 on 18/12/25.
//
import SwiftUI

// MARK: - RENT EQUIPMENT VIEW
struct RentEquipmentView: View {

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

                    // MARK: - Header
                    HStack {
                        Spacer()
                        Text("Rent Equipment")
                            .foregroundColor(.white)
                            .font(.system(size: 18, weight: .semibold))
                        Spacer()
                    }

                    // MARK: - Equipment List
                    ScrollView {
                        VStack(spacing: 16) {

                            equipmentCard(
                                image: "john tractor",
                                title: "John Deere 5075E Tractor",
                                rating: "4.8",
                                reviews: "124",
                                type: "Tractor",
                                distance: "2.5 km away",
                                price: "₹2500"
                            )

                            equipmentCard(
                                image: "mahindra",
                                title: "Mahindra 475 DI Tractor",
                                rating: "4.6",
                                reviews: "89",
                                type: "Tractor",
                                distance: "3.8 km away",
                                price: "₹2200"
                            )

                            equipmentCard(
                                image: "harvester",
                                title: "Combine Harvester CH450",
                                rating: "4.9",
                                reviews: "56",
                                type: "Harvester",
                                distance: "12.3 km away",
                                price: "₹5500"
                            )

                            equipmentCard(
                                image: "rotavator",
                                title: "Rotavator RT-250",
                                rating: "4.7",
                                reviews: "78",
                                type: "Soil Equipment",
                                distance: "5.1 km away",
                                price: "₹1800"
                            )
                        }
                        .padding(.top, 8)
                    }
                }
                .padding()
            }
        }
    }

    // MARK: - EQUIPMENT CARD
    func equipmentCard(
        image: String,
        title: String,
        rating: String,
        reviews: String,
        type: String,
        distance: String,
        price: String
    ) -> some View {

        let canBook = (
            title == "John Deere 5075E Tractor" ||
            title == "Mahindra 475 DI Tractor"
        )

        return HStack(spacing: 12) {

            Image(image)
                .resizable()
                .scaledToFill()
                .frame(width: 90, height: 90)
                .cornerRadius(12)

            VStack(alignment: .leading, spacing: 6) {

                Text(title)
                    .foregroundColor(.white)
                    .font(.system(size: 15, weight: .semibold))

                HStack(spacing: 6) {
                    Image(systemName: "star.fill")
                        .foregroundColor(.yellow)
                        .font(.system(size: 12))

                    Text("\(rating) (\(reviews))")
                        .foregroundColor(.gray)
                        .font(.system(size: 12))

                    Text(type)
                        .foregroundColor(.green)
                        .font(.system(size: 12))
                        .padding(.horizontal, 8)
                        .padding(.vertical, 2)
                        .background(Color.green.opacity(0.15))
                        .cornerRadius(8)
                }

                Text(distance)
                    .foregroundColor(.gray)
                    .font(.system(size: 12))

                HStack {
                    Text("\(price) /day")
                        .foregroundColor(.green)
                        .font(.system(size: 15, weight: .semibold))

                    Spacer()

                    if canBook {
                        NavigationLink {
                            // ✅ CONDITIONAL NAVIGATION
                            if title == "John Deere 5075E Tractor" {
                                EquipmentDetailsView()
                            } else {
                                EquipmentDetails2()
                            }
                        } label: {
                            Text("Book Now")
                                .foregroundColor(.black)
                                .font(.system(size: 14, weight: .semibold))
                                .padding(.horizontal, 14)
                                .padding(.vertical, 8)
                                .background(Color.green)
                                .cornerRadius(10)
                        }
                    } else {
                        Text("Unavailable")
                            .foregroundColor(.green)
                            .font(.system(size: 14, weight: .semibold))
                            .padding(.horizontal, 14)
                            .padding(.vertical, 8)
                            .overlay(
                                RoundedRectangle(cornerRadius: 10)
                                    .stroke(Color.green)
                            )
                    }
                }
            }
        }
        .padding()
        .background(Color.white.opacity(0.08))
        .cornerRadius(16)
    }
}

// MARK: - PREVIEW
struct RentEquipmentView_Previews: PreviewProvider {
    static var previews: some View {
        RentEquipmentView()
            .previewDevice("iPhone 14 Pro")
    }
}



