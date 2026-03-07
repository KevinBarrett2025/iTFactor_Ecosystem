import SwiftUI

struct DirectorShellView: View {
    var body: some View {
        VStack(spacing: 14) {
            Image(systemName: "rectangle.3.group")
                .font(.system(size: 42))
            Text("STSDirector Shell")
                .font(.title2.bold())
            Text("macOS coach and editor placeholder")
                .foregroundStyle(.secondary)
        }
        .padding(32)
        .frame(minWidth: 480, minHeight: 320)
        .accessibilityIdentifier("stsdirector-shell")
    }
}
