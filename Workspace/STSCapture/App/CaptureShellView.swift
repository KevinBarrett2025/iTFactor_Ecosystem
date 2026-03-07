import SwiftUI

struct CaptureShellView: View {
    var body: some View {
        VStack(spacing: 12) {
            Image(systemName: "record.circle")
                .font(.system(size: 44))
            Text("STSCapture Shell")
                .font(.title2.bold())
            Text("Phase 1 workspace bootstrap placeholder")
                .foregroundStyle(.secondary)
        }
        .padding(32)
        .accessibilityIdentifier("stscapture-shell")
    }
}
