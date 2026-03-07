import SwiftUI

struct WatchRemoteShellView: View {
    var body: some View {
        VStack(spacing: 8) {
            Image(systemName: "applewatch.radiowaves.left.and.right")
            Text("STSWatchRemote Shell")
                .font(.headline)
        }
        .padding()
    }
}
