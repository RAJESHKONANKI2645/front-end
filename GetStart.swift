//
// GetStart.swift
// Agri Connect
//
import SwiftUI

struct GetstartView: View {
    var body: some View {
        NavigationStack {  // ✅ Simple NavigationStack
            ZStack {
                // Background gradient
                LinearGradient(colors: [.blue.opacity(0.3), .purple.opacity(0.3)], startPoint: .topLeading, endPoint: .bottomTrailing)
                    .ignoresSafeArea()
                    .overlay(Color.white.opacity(0.25))
                    .blur(radius: 6)

                VStack {
                    Spacer().frame(height: 80)
                    
                    Image(systemName: "leaf.circle.fill")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 100, height: 100)
                        .foregroundColor(Color(red: 0/255, green: 147/255, blue: 129/255))
                        .padding(.bottom, 18)
                    
                    Text("AgriRent")
                        .font(.system(size: 38, weight: .semibold))
                        .foregroundColor(Color(red: 17/255, green: 57/255, blue: 63/255))
                        .padding(.bottom, 8)
                    
                    Text("Welcome to AgriRent")
                        .font(.system(size: 20, weight: .bold))
                        .foregroundColor(Color(red: 17/255, green: 57/255, blue: 63/255))
                        .padding(.top, 8)
                    
                    Text("Your platform for agriculture equipment rental\nand transport.")
                        .font(.system(size: 14))
                        .multilineTextAlignment(.center)
                        .foregroundColor(.gray)
                        .lineSpacing(4)
                        .padding(.horizontal, 36)
                        .padding(.top, 8)
                    
                    Spacer()
                    
                    // ✅ Simple NavigationLink
                    NavigationLink(destination: GetStartedView()) {
                        HStack {
                            Spacer()
                            Text("Next")
                                .font(.system(size: 18, weight: .semibold))
                                .foregroundColor(.white)
                            Spacer()
                        }
                        .padding(.vertical, 16)
                        .frame(maxWidth: 340)
                        .background(
                            RoundedRectangle(cornerRadius: 12, style: .continuous)
                                .fill(Color(red: 0/255, green: 147/255, blue: 129/255))
                        )
                    }
                    .padding(.horizontal, 18)
                    .padding(.bottom, 30)
                }
                .padding(.top)
            }
            .navigationBarHidden(true)
        }
        .preferredColorScheme(.dark)
    }
}

#Preview {
    GetstartView()
}
