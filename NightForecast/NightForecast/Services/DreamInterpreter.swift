import Foundation

enum DreamInterpreter {
    private static let symbolLibrary: [(keywords: [String], symbol: DreamSymbol)] = [
        (["water", "ocean", "sea", "rain", "river"], DreamSymbol(name: "Water", icon: "drop.fill", meaning: "Emotion is moving and wants a channel.", weight: 8)),
        (["house", "room", "hallway", "door", "hotel"], DreamSymbol(name: "Threshold", icon: "door.left.hand.open", meaning: "A transition is close and you already feel it.", weight: 7)),
        (["fox", "wolf", "bird", "cat", "snake"], DreamSymbol(name: "Animal Guide", icon: "pawprint.fill", meaning: "Instinct is trying to outrun your rational script.", weight: 9)),
        (["moon", "night", "star", "sky"], DreamSymbol(name: "Night Sky", icon: "moon.stars.fill", meaning: "Your attention is pulled toward patterns bigger than the current task.", weight: 6)),
        (["train", "car", "road", "bus", "plane"], DreamSymbol(name: "Transit", icon: "tram.fill", meaning: "Momentum exists, but direction still needs a vote.", weight: 7)),
        (["key", "lock", "map", "code"], DreamSymbol(name: "Access", icon: "key.fill", meaning: "Something closed is ready to open if you ask more directly.", weight: 10)),
        (["lightning", "fire", "sun", "glow"], DreamSymbol(name: "Charge", icon: "bolt.fill", meaning: "A sharp insight is near, but it will demand fast action.", weight: 8)),
        (["mirror", "face", "mask", "shadow"], DreamSymbol(name: "Reflection", icon: "face.smiling.inverse", meaning: "The dream is rehearsing identity, not just events.", weight: 6))
    ]

    private static let headlines = [
        "Signal rising before noon",
        "A hidden door is already ajar",
        "Your atmosphere favors bold asks",
        "Something unfinished wants daylight",
        "The pattern is stranger than the obstacle",
        "Momentum returns through one small move"
    ]

    private static let tones = [
        "Proceed softly, but do proceed.",
        "Trust the odd detail. It is the useful part.",
        "Do not chase certainty today; chase resonance.",
        "What repeats is asking for attention, not panic.",
        "Your best move is smaller and faster than expected."
    ]

    private static let summaries = [
        "This dream points to a near-term pivot: one conversation, one message, or one choice that changes the texture of the day.",
        "The subconscious is highlighting unfinished business and framing it as opportunity instead of threat.",
        "Your internal weather is unstable in a useful way. Expect a moment that feels fated because you are finally ready to notice it.",
        "The dream suggests a useful collision between instinct and structure. Make room for both.",
        "A recurring tension is becoming legible. Once named, it loses most of its power."
    ]

    private static let prompts = [
        "Send the message you have been editing in your head.",
        "Write down the one symbol you cannot shake and use it as today's filter.",
        "Protect one hour for a move that feels slightly irrational but clearly alive.",
        "Choose the unfinished task with the most emotional static and reduce it by one step.",
        "Pay attention to the first coincidence that repeats this afternoon."
    ]

    static func interpret(title: String, narrative: String, mood: DreamMood, unlockedForecast: Bool, capturedCount: Int, createdAt: Date = .now, id: UUID = UUID()) -> DreamEntry {
        let sanitizedTitle = String(title.prefix(500))
        let sanitizedNarrative = String(narrative.prefix(5000))
        let lowered = "\(sanitizedTitle) \(sanitizedNarrative)".lowercased()
        let seed = lowered.unicodeScalars.map(\.value).reduce(0, &+) &+ UInt32(mood.rawValue.unicodeScalars.map(\.value).reduce(0, &+))

        var matched: [DreamSymbol] = symbolLibrary.compactMap { entry in
            entry.keywords.contains(where: lowered.contains) ? entry.symbol : nil
        }

        if matched.isEmpty, !symbolLibrary.isEmpty {
            matched = [symbolLibrary[Int(seed % UInt32(symbolLibrary.count))].symbol]
        }

        let topSymbols = Array(matched.prefix(3))
        let intensityBase = narrative.count / 6 + topSymbols.reduce(0) { $0 + $1.weight }
        let moodBoost: Int
        switch mood {
        case .calm: moodBoost = 6
        case .electric: moodBoost = 16
        case .anxious: moodBoost = 12
        case .curious: moodBoost = 9
        }

        let aura: ForecastAura
        switch mood {
        case .calm: aura = .mist
        case .electric: aura = .neon
        case .anxious: aura = .ember
        case .curious: aura = .lunar
        }

        let headline = headlines[Int(seed % UInt32(headlines.count))]
        let tone = tones[Int((seed / 3) % UInt32(tones.count))]
        let actionPrompt = unlockedForecast ? prompts[Int((seed / 5) % UInt32(prompts.count))] : "Unlock Pro to reveal today's action ritual and recurring-symbol forecast."
        let summary: String

        if unlockedForecast {
            summary = summaries[Int((seed / 7) % UInt32(summaries.count))]
        } else {
            summary = "The first layer of the forecast is visible, but the deeper read is gated behind Pro. The dream suggests a strong repeat pattern around \(topSymbols.first?.name.lowercased() ?? "change")."
        }

        return DreamEntry(
            id: id,
            origin: .captured,
            createdAt: createdAt,
            title: title.isEmpty ? "Untitled Dream" : title,
            narrative: narrative,
            mood: mood,
            intensity: min(99, max(44, intensityBase + moodBoost)),
            symbols: topSymbols,
            forecast: ForecastCard(headline: headline, tone: tone, summary: summary, actionPrompt: actionPrompt, aura: aura),
            isForecastLocked: !unlockedForecast
        )
    }

    static func revealFullForecast(for entry: DreamEntry) -> DreamEntry {
        interpret(
            title: entry.title,
            narrative: entry.narrative,
            mood: entry.mood,
            unlockedForecast: true,
            capturedCount: 0,
            createdAt: entry.createdAt,
            id: entry.id
        )
    }
}
