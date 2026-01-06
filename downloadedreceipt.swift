//
//  downloadedreceipt.swift
//  Agri Connect
//
//  Created by Mac-24 on 18/12/25.
//
import SwiftUI

struct ReceiptDownloadedView: View {

    var body: some View {
        NavigationStack {   // ✅ Required for navigation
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

                VStack {

                    Spacer()

                    // MARK: - Success Icon
                    ZStack {
                        Circle()
                            .fill(Color.green)
                            .frame(width: 90, height: 90)
                            .shadow(color: Color.green.opacity(0.6), radius: 18)

                        Image(systemName: "checkmark")
                            .foregroundColor(.white)
                            .font(.system(size: 36, weight: .bold))
                    }

                    // MARK: - Title
                    Text("Downloaded!")
                        .foregroundColor(.white)
                        .font(.system(size: 22, weight: .bold))
                        .padding(.top, 16)

                    Text("Your receipt has been successfully saved to your device.")
                        .foregroundColor(.gray)
                        .font(.system(size: 14))
                        .multilineTextAlignment(.center)
                        .padding(.horizontal)
                        .padding(.top, 4)

                    Spacer().frame(height: 40)

                    // ✅ Open Receipt → ReceiptView
                    NavigationLink {
                        ReceiptView()
                    } label: {
                        Label("Open Receipt", systemImage: "arrow.up.right.square")
                            .foregroundColor(.white)
                            .font(.system(size: 16, weight: .semibold))
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.green)
                            .cornerRadius(14)
                    }
                    .padding(.horizontal)

                    // ✅ Back to Details → EquipmentDetailsView
                    NavigationLink {
                        EquipmentDetailsView()
                    } label: {
                        Text("Back to Details")
                            .foregroundColor(.gray)
                            .padding(.top, 14)
                    }

                    Spacer()
                }
            }
        }
    }
}

//
// MARK: - Preview
//
struct ReceiptDownloadedView_Previews: PreviewProvider {
    static var previews: some View {
        ReceiptDownloadedView()
            .previewDevice("iPhone 14 Pro")
    }
}
