import SwiftUI

struct ContentView: View {
    @State private var currentTime = Date()

    private let timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()

    private var timeString: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "HH:mm:ss"
        return formatter.string(from: currentTime)
    }

    var body: some View {
        ZStack {
            Color.black
                .ignoresSafeArea()

            VStack(spacing: 8) {
                Text(timeString)
                    .font(.custom("Courier New", size: 72))
                    .fontWeight(.bold)
                    .foregroundColor(Color(red: 0.0, green: 1.0, blue: 0.2))
                    .shadow(color: Color(red: 0.0, green: 1.0, blue: 0.2).opacity(0.8), radius: 12, x: 0, y: 0)
                    .shadow(color: Color(red: 0.0, green: 1.0, blue: 0.2).opacity(0.4), radius: 30, x: 0, y: 0)
                    .monospacedDigit()
                    .tracking(6)
            }
        }
        .onReceive(timer) { time in
            currentTime = time
        }
        .preferredColorScheme(.dark)
    }
}

#Preview {
    ContentView()
}
