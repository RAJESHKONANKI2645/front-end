//
//  inbox.swift
//  Agri Connect
//
//  Created by Mac-24 on 18/12/25.
//
import SwiftUI

struct ChatDetailView: View {

    // MARK: - Message Model
    struct ChatMessage: Identifiable {
        let id = UUID()
        let text: String
        let time: String
        let isSender: Bool
    }
    // MARK: - State
    @State private var messageText = ""
    @State private var messages: [ChatMessage] = [
        ChatMessage(
            text: "Hello! Your booking for the 8R 370 Tractor is confirmed for tomorrow at 9 AM.",
            time: "10:42 AM",
            isSender: false
        ),
        ChatMessage(
            text: "Please let us know if you need any assistance with transport.",
            time: "10:42 AM",
            isSender: false
        ),
        ChatMessage(
            text: "Great, thank you for the confirmation! Everything is set on my end.",
            time: "10:45 AM",
            isSender: true
        ),
        ChatMessage(
            text: "I'm looking forward to it!",
            time: "10:45 AM",
            isSender: true
        ),
        ChatMessage(
            text: "Perfect! The tractor will be ready for you at our main lot. See you tomorrow!",
            time: "10:46 AM",
            isSender: false
        )
    ]

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            VStack(spacing: 0) {

                // MARK: - Header
                HStack(spacing: 12) {
                    Button {
                        print("Back tapped")
                    } label: {
                        Image(systemName: "chevron.left")
                            .foregroundColor(.white)
                    }

                    Image("john tractor") // add to Assets
                        .resizable()
                        .scaledToFill()
                        .frame(width: 36, height: 36)
                        .clipShape(Circle())

                    Text("John Deere Rentals")
                        .foregroundColor(.white)
                        .font(.system(size: 16, weight: .semibold))

                    Spacer()

                    Button {
                        print("Call tapped")
                    } label: {
                        Image(systemName: "phone")
                            .foregroundColor(.white)
                    }

                    Button {
                        print("Info tapped")
                    } label: {
                        Image(systemName: "info.circle")
                            .foregroundColor(.white)
                    }
                }
                .padding()
                .background(Color.black)

                Divider().background(Color.white.opacity(0.1))

                // MARK: - Messages
                ScrollView {
                    VStack(spacing: 16) {

                        // Today Label
                        Text("Today")
                            .foregroundColor(.gray)
                            .font(.system(size: 12))
                            .padding(.vertical, 6)
                            .padding(.horizontal, 14)
                            .background(Color.white.opacity(0.08))
                            .cornerRadius(12)

                        ForEach(messages) { msg in
                            messageBubble(msg)
                        }
                    }
                    .padding()
                }

                // MARK: - Input Bar
                HStack(spacing: 12) {
                    Button {
                        print("Emoji tapped")
                    } label: {
                        Image(systemName: "face.smiling")
                            .foregroundColor(.gray)
                    }

                    TextField("Type a message...", text: $messageText)
                        .foregroundColor(.white)

                    Button {
                        print("Attachment tapped")
                    } label: {
                        Image(systemName: "paperclip")
                            .foregroundColor(.gray)
                    }

                    Button {
                        sendMessage()
                    } label: {
                        Image(systemName: "paperplane.fill")
                            .foregroundColor(.black)
                            .padding(10)
                            .background(Color.green)
                            .clipShape(Circle())
                    }
                }
                .padding()
                .background(Color.white.opacity(0.05))
            }
        }
    }

    // MARK: - Message Bubble
    func messageBubble(_ msg: ChatMessage) -> some View {
        HStack {
            if msg.isSender { Spacer() }

            VStack(alignment: .leading, spacing: 6) {
                Text(msg.text)
                    .foregroundColor(msg.isSender ? .black : .white)
                    .padding()
                    .background(msg.isSender ? Color.green : Color.white.opacity(0.15))
                    .cornerRadius(18)

                Text(msg.time)
                    .foregroundColor(.gray)
                    .font(.system(size: 11))
                    .padding(msg.isSender ? .trailing : .leading, 6)
            }

            if !msg.isSender { Spacer() }
        }
    }

    // MARK: - Send Message
    func sendMessage() {
        guard !messageText.isEmpty else { return }

        messages.append(
            ChatMessage(
                text: messageText,
                time: currentTime(),
                isSender: true
            )
        )

        messageText = ""
        print("Message sent")
    }

    func currentTime() -> String {
        let formatter = DateFormatter()
        formatter.timeStyle = .short
        return formatter.string(from: Date())
    }
}

//
// MARK: - Preview
//
struct ChatDetailView_Previews: PreviewProvider {
    static var previews: some View {
        ChatDetailView()
            .previewDevice("iPhone 14 Pro")
    }
}
           







