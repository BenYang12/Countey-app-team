import SwiftUI


struct ContentView: View {
    @State private var maxPeople: Int = 8
    @State private var people: Int = 0

    var fillRatio: Double {//i need this for color change
        guard maxPeople > 0 else{
            return 0
        }
        return min(Double(people) / Double(maxPeople), 1.0)
    }

    var body: some View {
        NavigationStack {
            ZStack {
                Color.blue.ignoresSafeArea()
                Color.red.opacity(fillRatio).ignoresSafeArea()//change opacity of red
                VStack(spacing: 20) {
                    Text("\(people) people")
                        .font(.system(size: 60))
                        .foregroundStyle(.white)
                    Spacer()
                    HStack(spacing: 30) {
                        CounterButton(systemImage: "minus") {
                            people = max(people - 1, 0)
                        }
                        CounterButton(systemImage: "plus") {
                            people = min(people + 1, maxPeople)
                        }
                    }
                    .padding(.bottom, 30)
                }
                .padding()
            }
            .toolbar {//settings "button", leed user to settings view
                ToolbarItem(placement: .topBarTrailing) {
                    NavigationLink {
                        SettingsView(maxPeople: $maxPeople)
                    } label: {
                        Image(systemName: "gearshape")
                            .foregroundStyle(.white)
                    }
                }
            }
        }
    }
}

struct SettingsView: View {//settings view
    @Binding var maxPeople: Int
    var body: some View {
        Form {
                Stepper("Max: \(maxPeople)", value: $maxPeople, in: 1...200)
        }
        .navigationTitle("Settings")
    }
}

struct CounterButton: View {
    let systemImage: String
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Image(systemName: systemImage)
                .font(.system(size: 40))
                .padding(25)
                .background(.white.opacity(0.2))
                .foregroundStyle(.white)
        }
        .buttonStyle(.plain)
    }
}



#Preview {
    ContentView()
}
