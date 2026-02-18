import SwiftUI

struct ContentView: View {
    
    let itemNames: [String] = ["Animal Farm", "Martin Eden", "Atomic habits", "Red, white and rooyal blue", "Harry Potter", "The Shining"]
    let itemIcons: [String] = ["leaf",
                               "person.fill",
                               "checkmark.seal.fill",
                               "heart.fill",
                               "wand.and.stars",
                               "sparkles"]
    let itemDescriptions: [String] = ["Fairytale about how communism is bad", "I need to read it fot philosophy class", " Good for being productive", "About a love between a royalty and american perident's son", "A story about a chosen boy", "A psychological horror"]
    let itemRatings: [Int] = [5, 0, 2, 3, 5, 4]
    let ratingLabel = "How cool: "
    let ratingEmoji = "🤯"
    @State private var currentIndex = 0
    @State private var tapCount = 0
    
    var body: some View {
        VStack(spacing: 16) {
            Image(systemName: itemIcons[currentIndex])
                .font(.system(size: 80))
                .foregroundStyle(.green)
                .padding(.top, 8)
            
            Text(itemNames[currentIndex])
                .font(.title)
                .bold()
                .multilineTextAlignment(.center)
                .padding(.horizontal)
            
            Divider()
                .padding(.horizontal)
            
            Text(itemDescriptions[currentIndex])
                .font(.body)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal)
            
            VStack() {
                Text(ratingLabel)
                    .font(.headline)
                if itemRatings[currentIndex] == 0 {
                    Text("No rating,read it")
                        .foregroundStyle(.secondary)
                } else {
                    Text(String(repeating: ratingEmoji, count: itemRatings[currentIndex]))
                        .font(.title2)
                }
            }
            .padding(4)
            
            Button("Surprise me!") {
                var newIndex: Int
                repeat {
                    newIndex = Int.random(in: 0..<itemNames.count)
                } while newIndex == currentIndex
                currentIndex = newIndex
                tapCount += 1
            }
            .buttonStyle(.borderedProminent)
            .padding(6)
            
            Text("Card Explored: \(tapCount)")
                .foregroundStyle(.secondary)
                .padding(.top, 8)
            
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
