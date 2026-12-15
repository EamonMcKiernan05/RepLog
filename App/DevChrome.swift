import SwiftUI

/// RepLog Dev's permanent marker. The Dev build is installed beside the real
/// RepLog and uses the same screens, so every root screen (onboarding included)
/// carries this orange strip: a Dev screen can never be mistaken for the app
/// Eamon actually trains with.
struct DevBanner: View {
    var body: some View {
        HStack(spacing: 6) {
            Image(systemName: "hammer.fill")
            Text("DEV BUILD")
                .tracking(1.2)
        }
        .font(.caption.weight(.bold))
        .foregroundStyle(Color.black)
        .frame(maxWidth: .infinity)
        .padding(.vertical, 5)
        .background(Palette.accent)
        .accessibilityIdentifier("dev-banner")
    }
}

/// Adds the Dev banner above every root screen in the Dev build. The shipping
/// target gets a no-op modifier, so RepLogApp has one code path.
struct DevChrome: ViewModifier {
    @ViewBuilder
    func body(content: Content) -> some View {
        #if REPLOG_DEV
        content.safeAreaInset(edge: .top, spacing: 0) { DevBanner() }
        #else
        content
        #endif
    }
}
