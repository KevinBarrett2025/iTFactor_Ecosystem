import SwiftUI

struct SmartFillUtilityShellView: View {
    var body: some View {
        VStack(spacing: 12) {
            Image(systemName: "wand.and.sparkles")
                .font(.system(size: 42))
            Text("SmartFillUtility Shell")
                .font(.title2.bold())
            Text("Standalone utility placeholder")
                .foregroundStyle(.secondary)
        }
        .padding(32)
        .accessibilityIdentifier("smartfillutility-shell")
    }
}
