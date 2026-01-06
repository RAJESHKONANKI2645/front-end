//
//  security and privacy.swift
//  Agri Connect
//
//  Created by Mac-24 on 18/12/25.
//
import SwiftUI

struct SecurityPrivacyView: View {

    @Environment(\.dismiss) private var dismiss

    var body: some View {
        ZStack {
            // Background
            Color.black
                .ignoresSafeArea()

            VStack(spacing: 24) {

                // MARK: - Header
                HStack {
                    Button {
                        dismiss()
                    } label: {
                        Image(systemName: "chevron.left")
                            .foregroundColor(.white)
                            .font(.system(size: 18))
                    }

                    Spacer()

                    Text("Security & Privacy")
                        .foregroundColor(.white)
                        .font(.system(size: 28, weight: .semibold))

                    Spacer()
                }

                // MARK: - Options (ONLY Change Password)
                VStack(spacing: 14) {

                    // ✅ Navigate to ChangePasswordView
                    NavigationLink {
                        ChangePasswordView()
                    } label: {
                        optionRow(title: "Change Password")
                    }
                    .buttonStyle(.plain)
                }

                Spacer()
            }
            .padding()
        }
        .navigationBarHidden(true)
    }

    // MARK: - Option Row
    func optionRow(title: String) -> some View {
        HStack {
            Text(title)
                .foregroundColor(.white)
                .font(.system(size: 16))

            Spacer()

            Image(systemName: "chevron.right")
                .foregroundColor(.gray)
                .font(.system(size: 14))
        }
        .padding()
        .background(Color.white.opacity(0.1))
        .cornerRadius(14)
    }
}

// MARK: - Preview
struct SecurityPrivacyView_Previews: PreviewProvider {
    static var previews: some View {
        NavigationStack {
            SecurityPrivacyView()
        }
        .previewDevice("iPhone 14 Pro")
        .preferredColorScheme(.dark)
    }
}
