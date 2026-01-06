//
//  sarahchat.swift
//  Agri Connect
//
//  Created by Mac-24 on 23/12/25.
//
import SwiftUI

struct ChatConversationView: View {

    @State private var messageText = ""

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            VStack(spacing: 0) {

                // MARK: - Header
                HStack(spacing: 12) {
                    Image(systemName: "chevron.left")
                        .foregroundColor(.white)

                    ZStack(alignment: .bottomTrailing) {
                        Image("avatar1")
                            .resizable()
                            .scaledToFill()
                            .frame(width: 36, height: 36)
                            .clipShape(Circle())

                        Circle()
                            .fill(Color.green)
                            .frame(width: 10, height: 10)
                            .offset(x: 2, y: 2)
                    }

                    Text("Sarah P.")
                        .foregroundColor(.white)
                        .font(.system(size: 18, weight: .semibold))

                    Spacer()

                    Image(systemName: "phone")
                        .foregroundColor(.white)

                    Image(systemName: "info.circle")
                        .foregroundColor(.white)
                }
                .padding()

                Divider().background(Color.white.opacity(0.1))

                // MARK: - Chat Messages
                ScrollView {
                    VStack(spacing: 18) {

                        Text("Today")
                            .foregroundColor(.gray)
                            .font(.system(size: 13))
                            .padding(.horizontal, 14)
                            .padding(.vertical, 6)
                            .background(Color.white.opacity(0.1))
                            .cornerRadius(20)
                            .padding(.top, 10)

                        incomingBubble(
                            text: "Hey Sarah, is the tractor available for rent next week?",
                            time: "10:42 AM"
                        )

                        outgoingBubble(
                            text: "Hi! Yes, it's free from Monday to Friday. Which dates are you looking at?",
                            time: "10:45 AM"
                        )

                        incomingBubble(
                            text: "Great! I'll need it from Tuesday to Thursday. What are the rates?",
                            time: "10:46 AM"
                        )

                        outgoingBubble(
                            text: "It's $200 per day. I'll send over the rental agreement. Can you confirm?",
                            time: "10:47 AM"
                        )

                        Spacer(minLength: 30)
                    }
                    .padding(.horizontal)
                }

                Divider().background(Color.white.opacity(0.1))

                // MARK: - Message Input with Send Button
                HStack(spacing: 12) {

                    Image(systemName: "smiley")
                        .foregroundColor(.gray)
                        .font(.system(size: 22))

                    TextField("Type a message...", text: $messageText)
                        .foregroundColor(.white)

                    Image(systemName: "paperclip")
                        .foregroundColor(.gray)
                        .font(.system(size: 20))

                    Button {
                        sendMessage()
                    } label: {
                        Image(systemName: "paperplane.fill")
                            .foregroundColor(messageText.isEmpty ? .gray : .green)
                            .font(.system(size: 20))
                    }
                    .disabled(messageText.isEmpty)
                }
                .padding()
                .background(Color.white.opacity(0.08))
                .cornerRadius(28)
                .padding()
            }
        }
    }

    // MARK: - Send Action
    func sendMessage() {
        print("Sent message: \(messageText)")
        messageText = ""
    }

    // MARK: - Incoming Message
    func incomingBubble(text: String, time: String) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(text)
                .foregroundColor(.white)
                .padding()
                .background(Color.white.opacity(0.15))
                .cornerRadius(18)

            Text(time)
                .foregroundColor(.gray)
                .font(.system(size: 12))
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    // MARK: - Outgoing Message
    func outgoingBubble(text: String, time: String) -> some View {
        VStack(alignment: .trailing, spacing: 6) {
            Text(text)
                .foregroundColor(.black)
                .padding()
                .background(Color.green)
                .cornerRadius(18)

            Text(time)
                .foregroundColor(.gray)
                .font(.system(size: 12))
        }
        .frame(maxWidth: .infinity, alignment: .trailing)
    }
}

struct ChatConversationView_Previews: PreviewProvider {
    static var previews: some View {
        ChatConversationView()
            .previewDevice("iPhone 14 Pro")
            .preferredColorScheme(.dark)
    }
}
