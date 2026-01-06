//
//  trackrequest.swift
//  Agri Connect
//
//  Created by Mac-24 on 18/12/25.
//
import SwiftUI

struct TrackRequestsView: View {

    enum Filter: String {
        case all = "all"
        case active = "active"
        case completed = "completed"
    }

    @State private var selectedFilter: Filter = .all

    var body: some View {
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
                    Spacer()
                    Text("Booking Details")
                        .foregroundColor(.white)
                        .font(.system(size: 18, weight: .semibold))
                    Spacer()
                }
                .padding()

                // MARK: - Filters
                HStack(spacing: 12) {
                    filterButton(.all)
                    filterButton(.active)
                    filterButton(.completed)
                }
                .padding(.horizontal)

                // MARK: - Requests List
                ScrollView {
                    VStack(spacing: 16) {

                        if selectedFilter != .completed {
                            equipmentCard()
                            transportCard()
                        }

                        if selectedFilter != .active {
                            completedCard()
                        }
                    }
                    .padding()
                }
            }
        }
    }

    // MARK: - Filter Button
    func filterButton(_ filter: Filter) -> some View {
        Button {
            selectedFilter = filter
        } label: {
            Text(filter.rawValue.capitalized)
                .foregroundColor(selectedFilter == filter ? .black : .white)
                .padding(.horizontal, 16)
                .padding(.vertical, 8)
                .background(
                    selectedFilter == filter ?
                    Color.orange :
                    Color.white.opacity(0.1)
                )
                .cornerRadius(18)
        }
    }

    // MARK: - Equipment Card
    func equipmentCard() -> some View {
        requestCard(
            icon: "tractor",
            title: "John Deere 5075E Tractor",
            id: "REQ001",
            status: "Active",
            statusColor: .green,
            location: "Pune, Maharashtra",
            date: "2024-01-15 to 2024-01-20",
            provider: "Ramesh Equipment Rentals",
            total: "₹ 12,500"
        )
    }

    // MARK: - Transport Card
    func transportCard() -> some View {
        requestCard(
            icon: "truck.box.fill",
            title: "Medium Truck Transport",
            id: "TRN001",
            status: "In Transit",
            statusColor: .blue,
            location: "Satara → Mumbai",
            date: "2024-01-16 10:00 AM",
            provider: "FastMove Transport",
            total: "₹ 3,500"
        )
    }

    // MARK: - Completed Card
    func completedCard() -> some View {
        requestCard(
            icon: "tractor",
            title: "Combine Harvester CH450",
            id: "REQ002",
            status: "Completed",
            statusColor: .gray,
            location: "Pune, Maharashtra",
            date: "2024-01-10 to 2024-01-12",
            provider: "AgriTech Rentals",
            total: "₹ 11,000"
        )
    }

    // MARK: - Request Card
    func requestCard(
        icon: String,
        title: String,
        id: String,
        status: String,
        statusColor: Color,
        location: String,
        date: String,
        provider: String,
        total: String
    ) -> some View {

        VStack(alignment: .leading, spacing: 12) {

            HStack {
                Image(systemName: icon)
                    .foregroundColor(.green)

                VStack(alignment: .leading) {
                    Text(title)
                        .foregroundColor(.white)
                        .font(.system(size: 15, weight: .semibold))
                    Text("ID: \(id)")
                        .foregroundColor(.gray)
                        .font(.system(size: 12))
                }

                Spacer()

                Text(status)
                    .foregroundColor(statusColor)
                    .font(.system(size: 12, weight: .semibold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(statusColor.opacity(0.15))
                    .cornerRadius(12)
            }

            infoRow("location.fill", location)
            infoRow("calendar", date)

            HStack {
                VStack(alignment: .leading) {
                    Text("Provider")
                        .foregroundColor(.gray)
                        .font(.system(size: 12))
                    Text(provider)
                        .foregroundColor(.white)
                        .font(.system(size: 13))
                }

                Spacer()

                VStack(alignment: .leading) {
                    Text("Total")
                        .foregroundColor(.gray)
                        .font(.system(size: 12))
                    Text(total)
                        .foregroundColor(.green)
                        .font(.system(size: 14, weight: .bold))
                }
            }
        }
        .padding()
        .background(Color.white.opacity(0.08))
        .cornerRadius(16)
    }

    func infoRow(_ icon: String, _ text: String) -> some View {
        HStack {
            Image(systemName: icon)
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
struct TrackRequestsView_Previews: PreviewProvider {
    static var previews: some View {
        TrackRequestsView()
            .previewDevice("iPhone 14 Pro")
    }
}

