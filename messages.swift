//
//  messages.swift
//  Agri Connect
//
//  Created by Mac-24 on 18/12/25.
//
import SwiftUI

struct MessagesView: View {

    // MARK: - Models
    struct Message: Identifiable {
        let id = UUID()
        let name: String
        let lastMessage: String
        let time: String
        let unread: Bool
        let avatar: Avatar
    }

    enum Avatar {
        case image(String)
        case letter(String, Color)
    }

    // MARK: - Sample Data
    let messages: [Message] = [
        Message(
            name: "John Deere Rentals",
            lastMessage: "Your booking is confirmed! The tra...",
            time: "10:45 AM",
            unread: true,
            avatar: .image("john tractor")
        ),
        Message(
            name: "Sarah P.",
            lastMessage: "Hi there, I have a question about t...",
            time: "9:30 AM",
            unread: true,
            avatar: .image("avatar1")
        )
    ]

    var body: some View {
        NavigationStack {
            ZStack {
                Color.black.ignoresSafeArea()

                VStack {

                    // MARK: - Header
                    HStack {
                        Text("Messages")
                            .foregroundColor(.white)
                            .font(.system(size: 22, weight: .bold))

                        Spacer()

                        Image(systemName: "magnifyingglass")
                            .foregroundColor(.white)
                    }
                    .padding()

                    // MARK: - Messages List
                    ScrollView {
                        VStack(spacing: 12) {
                            ForEach(messages) { msg in
                                NavigationLink {
                                    destinationView(for: msg)
                                } label: {
                                    messageRow(msg)
                                }
                                .buttonStyle(.plain)
                            }
                        }
                        .padding(.horizontal)
                    }

                    Spacer()
                }
            }
        }
    }

    // MARK: - Navigation Destination Logic
    @ViewBuilder
    func destinationView(for msg: Message) -> some View {
        if msg.name == "John Deere Rentals" {
            ChatDetailView()     // ✅ GOES TO CHAT MESSAGE PAGE
        } else {
            ChatConversationView() // or any other chat page
        }
    }

    // MARK: - Message Row
    func messageRow(_ msg: Message) -> some View {
        HStack(spacing: 12) {

            avatarView(msg.avatar)

            VStack(alignment: .leading, spacing: 6) {
                HStack {
                    Text(msg.name)
                        .foregroundColor(.white)
                        .font(.system(size: 15, weight: .semibold))

                    Spacer()

                    Text(msg.time)
                        .foregroundColor(.gray)
                        .font(.system(size: 12))
                }

                Text(msg.lastMessage)
                    .foregroundColor(msg.unread ? .green : .gray)
                    .font(.system(size: 14))
                    .lineLimit(1)
            }

            if msg.unread {
                Circle()
                    .fill(Color.green)
                    .frame(width: 8, height: 8)
            }
        }
        .padding()
        .background(
            msg.unread
            ? Color.white.opacity(0.08)
            : Color.white.opacity(0.03)
        )
        .cornerRadius(14)
    }

    // MARK: - Avatar View
    func avatarView(_ avatar: Avatar) -> some View {
        Group {
            switch avatar {
            case .image(let name):
                Image(name)
                    .resizable()
                    .scaledToFill()

            case .letter(let letter, let color):
                ZStack {
                    Circle().fill(color)
                    Text(letter)
                        .foregroundColor(.white)
                        .font(.system(size: 18, weight: .bold))
                }
            }
        }
        .frame(width: 48, height: 48)
        .clipShape(Circle())
    }
}

// MARK: - Preview
struct MessagesView_Previews: PreviewProvider {
    static var previews: some View {
        MessagesView()
            .previewDevice("iPhone 14 Pro")
            .preferredColorScheme(.dark)
    }
}
