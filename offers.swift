//
//  offers.swift
//  Agri Connect
//
//  Created by Mac-24 on 18/12/25.
//
import SwiftUI

struct OffersDiscountsView: View {

    var body: some View {
        NavigationStack {
            ZStack {
                // Background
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

                        Text("Offers & Discounts")
                            .foregroundColor(.white)
                            .font(.system(size: 18, weight: .semibold))

                        Spacer()
                    }
                    .padding()

                    // MARK: - Content
                    ScrollView {
                        VStack(spacing: 16) {

                            offerCard(
                                title: "First Booking Discount",
                                subtitle: "Get 30% off on your first equipment rental",
                                badge: "30% OFF",
                                gradient: [Color.green, Color.green.opacity(0.8)],
                                promoCode: "FIRST30",
                                validTill: "28 Feb 2024",
                                minOrder: "₹ 2000",
                                actionTitle: "Browse Equipment"
                            )

                            offerCard(
                                title: "Transport Special",
                                subtitle: "Flat ₹500 off on transport bookings above ₹2000",
                                badge: "₹500 OFF",
                                gradient: [Color.blue, Color.blue.opacity(0.8)],
                                promoCode: "TRANSPORT500",
                                validTill: "15 Feb 2024",
                                minOrder: "₹ 2000",
                                actionTitle: "Book Transport"
                            )

                            offerCard(
                                title: "Weekend Deal",
                                subtitle: "20% off on all equipment rentals on weekends",
                                badge: "20% OFF",
                                gradient: [Color.purple, Color.purple.opacity(0.8)],
                                promoCode: "WEEKEND20",
                                validTill: "31 Mar 2024",
                                minOrder: "₹ 1500",
                                actionTitle: "Browse Equipment"
                            )

                            offerCard(
                                title: "Bulk Booking Offer",
                                subtitle: "Book for 5+ days and get 25% off",
                                badge: "25% OFF",
                                gradient: [Color.orange, Color.orange.opacity(0.8)],
                                promoCode: "BULK25",
                                validTill: "15 Mar 2024",
                                minOrder: "₹ 5000",
                                actionTitle: "Browse Equipment"
                            )

                            // MARK: - Terms
                            VStack(alignment: .leading, spacing: 8) {
                                Text("Terms & Conditions")
                                    .foregroundColor(.white)
                                    .font(.system(size: 16, weight: .semibold))

                                termText("Offers cannot be combined with other promotions")
                                termText("Discount applies to base fare only")
                                termText("Valid for new and existing users")
                                termText("Subject to availability")
                            }
                            .padding(.top, 8)
                        }
                        .padding(.horizontal)
                    }
                }
            }
        }
    }

    // MARK: - Offer Card
    func offerCard(
        title: String,
        subtitle: String,
        badge: String,
        gradient: [Color],
        promoCode: String,
        validTill: String,
        minOrder: String,
        actionTitle: String
    ) -> some View {

        VStack(spacing: 0) {

            // Top Gradient
            ZStack(alignment: .topTrailing) {
                LinearGradient(
                    gradient: Gradient(colors: gradient),
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )

                VStack(alignment: .leading, spacing: 6) {
                    Text(title)
                        .foregroundColor(.white)
                        .font(.system(size: 16, weight: .semibold))
                    Text(subtitle)
                        .foregroundColor(.white.opacity(0.9))
                        .font(.system(size: 13))
                }
                .padding()

                Text(badge)
                    .foregroundColor(.white)
                    .font(.system(size: 14, weight: .bold))
                    .padding(.horizontal, 12)
                    .padding(.vertical, 6)
                    .background(Color.white.opacity(0.25))
                    .cornerRadius(12)
                    .padding()
            }
            .frame(height: 110)

            // Details
            VStack(alignment: .leading, spacing: 10) {

                HStack {
                    VStack(alignment: .leading) {
                        Text("Promo Code")
                            .foregroundColor(.gray)
                            .font(.system(size: 12))
                        Text(promoCode)
                            .foregroundColor(.white)
                            .font(.system(size: 15, weight: .bold))
                    }

                    Spacer()

                    Button {
                        UIPasteboard.general.string = promoCode
                    } label: {
                        Label("Copy", systemImage: "doc.on.doc")
                            .foregroundColor(.white)
                            .padding(.horizontal, 14)
                            .padding(.vertical, 8)
                            .background(Color.purple)
                            .cornerRadius(10)
                    }
                }

                infoRow("Valid until", validTill)
                infoRow("Minimum order", minOrder)

                // ✅ Navigation based on button title
                NavigationLink {
                    actionTitle == "Browse Equipment"
                    ? AnyView(RentEquipmentView())
                    : AnyView(BookTransportView())
                } label: {
                    Text(actionTitle)
                        .foregroundColor(.green)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .overlay(
                            RoundedRectangle(cornerRadius: 12)
                                .stroke(Color.green, lineWidth: 1)
                        )
                }
            }
            .padding()
            .background(Color.white.opacity(0.06))
        }
        .cornerRadius(18)
    }

    // MARK: - Helpers
    func infoRow(_ title: String, _ value: String) -> some View {
        HStack {
            Text(title)
                .foregroundColor(.gray)
                .font(.system(size: 13))
            Spacer()
            Text(value)
                .foregroundColor(.gray)
                .font(.system(size: 13))
        }
    }

    func termText(_ text: String) -> some View {
        Text("• \(text)")
            .foregroundColor(.gray)
            .font(.system(size: 13))
    }
}

// MARK: - Preview
struct OffersDiscountsView_Previews: PreviewProvider {
    static var previews: some View {
        OffersDiscountsView()
            .previewDevice("iPhone 14 Pro")
            .preferredColorScheme(.dark)
    }
}



