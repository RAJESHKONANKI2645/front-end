//
// GetStartedView.swift
// Agri Connect
//
import SwiftUI

// MARK: - Model
struct OnboardingPage: Identifiable {
    let id = UUID()
    let iconName: String
    let title: String
    let description: String
    let gradient: [Color]
}

// MARK: - Main View
struct GetStartedView: View {

    @State private var selection: Int = 0

    private let pages: [OnboardingPage] = [
        OnboardingPage(
            iconName: "clock",
            title: "Instant Booking",
            description: "Book tractors and equipment instantly for urgent farming needs.",
            gradient: [Color.purple.opacity(0.95), Color.purple]
        ),
        OnboardingPage(
            iconName: "map",
            title: "Real-Time Tracking",
            description: "Track your equipment live with accurate ETA and location updates.",
            gradient: [Color.orange.opacity(0.95), Color.orange]
        ),
        OnboardingPage(
            iconName: "leaf.fill",
            title: "Rent Agricultural Equipment",
            description: "Access modern tractors and farming tools on demand at affordable prices.",
            gradient: [Color.green.opacity(0.95), Color.green]
        ),
        OnboardingPage(
            iconName: "car.fill",
            title: "Book Transport Services",
            description: "Schedule safe transport for crops and supplies with trusted drivers.",
            gradient: [Color.blue.opacity(0.95), Color.blue]
        )
    ]

    private let background = Color(red: 8/255, green: 17/255, blue: 28/255)
    private let buttonAccent = Color(red: 0/255, green: 200/255, blue: 150/255)
    private let inactiveDot = Color.white.opacity(0.22)

    var body: some View {
        NavigationStack {
            ZStack {
                background.ignoresSafeArea()

                VStack {

                    // MARK: - Top Bar
                    HStack {
                        Spacer()
                        NavigationLink(destination: CreateAccountView()) {
                            Text("Skip")
                                .font(.system(size: 20))
                                .foregroundColor(.white.opacity(0.65))
                        }
                        .padding(.trailing, 20)
                        .padding(.top, 20)
                    }

                    // Push cards to center
                    Spacer()

                    // MARK: - Centered Cards
                    VStack {

                        TabView(selection: $selection) {
                            ForEach(Array(pages.enumerated()), id: \.offset) { index, page in
                                CardView(page: page)
                                    .tag(index)
                            }
                        }
                        .tabViewStyle(.page(indexDisplayMode: .never))
                        .frame(height: 380)
                        .padding(.horizontal, 20)

                        // MARK: - Page Indicators
                        HStack(spacing: 12) {
                            ForEach(0..<pages.count, id: \.self) { i in
                                Circle()
                                    .frame(
                                        width: i == selection ? 10 : 8,
                                        height: i == selection ? 10 : 8
                                    )
                                    .foregroundColor(
                                        i == selection ? buttonAccent : inactiveDot
                                    )
                                    .animation(.easeInOut(duration: 0.18), value: selection)
                            }
                        }
                        .padding(.top, 18)
                    }

                    Spacer()

                    // MARK: - Bottom Button
                    if selection == pages.count - 1 {
                        NavigationLink(destination: CreateAccountView()) {
                            actionButton(title: "Get Started")
                        }
                    } else {
                        Button(action: nextPage) {
                            actionButton(title: "Next")
                        }
                    }
                }
            }
            .navigationBarHidden(true)
        }
        .preferredColorScheme(.dark)
    }

    private func nextPage() {
        withAnimation(.easeInOut(duration: 0.3)) {
            selection += 1
        }
    }

    // MARK: - Reusable Button
    private func actionButton(title: String) -> some View {
        HStack {
            Spacer()
            Text(title)
                .font(.system(size: 20, weight: .semibold))
                .foregroundColor(.white)
            Image(systemName: "arrow.right")
                .foregroundColor(.white)
            Spacer()
        }
        .padding(.vertical, 14)
        .frame(maxWidth: .infinity)
        .background(
            LinearGradient(
                gradient: Gradient(colors: [buttonAccent, Color.green]),
                startPoint: .leading,
                endPoint: .trailing
            )
        )
        .cornerRadius(12)
        .shadow(color: buttonAccent.opacity(0.3), radius: 18, x: 0, y: 10)
        .padding(.horizontal, 28)
        .padding(.bottom, 42)
    }
}

// MARK: - Card View
struct CardView: View {

    let page: OnboardingPage

    var body: some View {
        VStack(spacing: 20) {

            Image(systemName: page.iconName)
                .symbolRenderingMode(.hierarchical)
                .font(.system(size: 36))
                .foregroundStyle(.white.opacity(0.95))
                .padding(.top, 20)

            Text(page.title)
                .font(.system(size: 30, weight: .semibold))
                .foregroundColor(.white)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 20)

            // ✅ BIGGER DESCRIPTION FONT
            Text(page.description)
                .font(.system(size: 20, weight: .medium))
                .foregroundColor(.white.opacity(0.95))
                .multilineTextAlignment(.center)
                .lineSpacing(6)
                .padding(.horizontal, 24)

            Spacer()
        }
        .frame(maxWidth: .infinity)
        .background(
            LinearGradient(
                gradient: Gradient(colors: page.gradient),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        )
        .cornerRadius(22)
        .shadow(color: page.gradient.last!.opacity(0.18), radius: 10, x: 0, y: 8)
    }
}

// MARK: - Preview
#Preview {
    GetStartedView()
}
