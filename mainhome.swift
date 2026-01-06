//
//  mainhome.swift
//  Agri Connect
//
//  Created by Mac-24 on 30/12/25.
//
import SwiftUI

// MARK: - MAIN ROOT VIEW WITH TAB BAR
struct AgriRentAppView: View {
    var body: some View {
        TabView {
            NavigationStack {
                AgriRentHomeView()
            }
            .tabItem {
                Image(systemName: "house.fill")
                Text("Home")
            }

            NavigationStack {
                RentEquipmentView()
            }
            .tabItem {
                Image(systemName: "tractor")
                Text("Equipment")
            }

            NavigationStack {
                MessagesView()
            }
            .tabItem {
                Image(systemName: "message.fill")
                Text("Messages")
            }

            NavigationStack {
                ProfileView()
            }
            .tabItem {
                Image(systemName: "gearshape.fill")
                Text("Settings")
            }
        }
        .accentColor(Color(red: 22/255, green: 187/255, blue: 137/255))
    }
}

// MARK: - HOME DASHBOARD
struct AgriRentHomeView: View {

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

            ScrollView {
                VStack(alignment: .leading, spacing: 20) {

                    // MARK: - Header
                    HStack {
                        VStack(alignment: .leading, spacing: 4) {
                            Text("Agri Rent")
                                .font(.system(size: 22, weight: .bold))
                                .foregroundColor(.white)

                            Text("Welcome, Farmer")
                                .font(.system(size: 14))
                                .foregroundColor(.white.opacity(0.6))
                        }

                        Spacer()

                        NavigationLink {
                            ProfileView()
                        } label: {
                            Circle()
                                .fill(Color.white.opacity(0.15))
                                .frame(width: 36, height: 36)
                                .overlay(
                                    Image(systemName: "person")
                                        .foregroundColor(.white)
                                )
                        }
                    }

                    // MARK: - Feature Cards
                    LazyVGrid(
                        columns: [
                            GridItem(.flexible(), spacing: 16),
                            GridItem(.flexible(), spacing: 16)
                        ],
                        spacing: 16
                    ) {

                        NavigationLink {
                            RentEquipmentView()
                        } label: {
                            FeatureCard(
                                icon: "tractor",
                                iconColor: .green,
                                title: "Rent Equipment",
                                subtitle: "Tractors, harvesters,\nand more"
                            )
                        }

                        NavigationLink {
                            BookTransportView()
                        } label: {
                            FeatureCard(
                                icon: "truck",
                                iconColor: .blue,
                                title: "Book Transport",
                                subtitle: "For produce,\nsupplies & more"
                            )
                        }

                        NavigationLink {
                            TrackRequestsView()
                        } label: {
                            FeatureCard(
                                icon: "clock",
                                iconColor: .orange,
                                title: "Booking Details",
                                subtitle: "View status of your\nbookings"
                            )
                        }

                        NavigationLink {
                            OffersDiscountsView()
                        } label: {
                            FeatureCard(
                                icon: "tag",
                                iconColor: .purple,
                                title: "Offers",
                                subtitle: "Special deals &\ndiscounts"
                            )
                        }
                    }
                    .buttonStyle(.plain)

                    // MARK: - Quick Actions
                    Text("Quick Actions")
                        .font(.system(size: 18, weight: .semibold))
                        .foregroundColor(.white)

                    HStack(spacing: 12) {
                        NavigationLink {
                            EmergencyTransportView()
                        } label: {
                            QuickActionCard(
                                icon: "exclamationmark.triangle",
                                color: .red,
                                title: "Emergency Transport"
                            )
                        }
                    }
                    .buttonStyle(.plain)

                    // MARK: - Recent Activity
                    Text("Recent Activity")
                        .font(.system(size: 18, weight: .semibold))
                        .foregroundColor(.white)

                    VStack(spacing: 8) {
                        Image(systemName: "clock")
                            .font(.system(size: 30))
                            .foregroundColor(.white.opacity(0.4))

                        Text("No recent activity")
                            .foregroundColor(.white.opacity(0.6))

                        Text("Your recent bookings will appear here")
                            .font(.system(size: 12))
                            .foregroundColor(.white.opacity(0.4))
                    }
                    .frame(maxWidth: .infinity)

                    Spacer()
                }
                .padding(20)
            }
        }
    }
}

// MARK: - FEATURE CARD
struct FeatureCard: View {
    let icon: String
    let iconColor: Color
    let title: String
    let subtitle: String

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Circle()
                .fill(iconColor.opacity(0.15))
                .frame(width: 36, height: 36)
                .overlay(
                    Image(systemName: icon)
                        .foregroundColor(iconColor)
                )

            Text(title)
                .font(.system(size: 16, weight: .semibold))
                .foregroundColor(.white)

            Text(subtitle)
                .font(.system(size: 13))
                .foregroundColor(.white.opacity(0.6))
        }
        .padding()
        .frame(maxWidth: .infinity, minHeight: 130)
        .background(Color.white.opacity(0.06))
        .cornerRadius(16)
    }
}

// MARK: - QUICK ACTION CARD
struct QuickActionCard: View {
    let icon: String
    let color: Color
    let title: String

    var body: some View {
        HStack(spacing: 12) {
            Circle()
                .fill(color.opacity(0.15))
                .frame(width: 34, height: 34)
                .overlay(
                    Image(systemName: icon)
                        .foregroundColor(color)
                )

            Text(title)
                .font(.system(size: 14, weight: .medium))
                .foregroundColor(.white)

            Spacer()
        }
        .padding()
        .background(Color.white.opacity(0.06))
        .cornerRadius(14)
    }
}

// MARK: - PREVIEW
struct AgriRentAppView_Previews: PreviewProvider {
    static var previews: some View {
        AgriRentAppView()
            .previewDevice("iPhone 14 Pro")
    }
}

