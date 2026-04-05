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
        (["mirror", "face", "mask", "shadow"], DreamSymbol(name: "Reflection", icon: "face.smiling.inverse", meaning: "The dream is rehearsing identity, not just events.", weight: 6)),
        (["stairs", "ladder", "elevator", "climb"], DreamSymbol(name: "Ascent", icon: "stairs", meaning: "Something is asking to move upward before it feels comfortable.", weight: 7)),
        (["window", "glass", "screen", "eye"], DreamSymbol(name: "Window", icon: "rectangle.portrait.on.rectangle.portrait", meaning: "A clearer point of view is available if you pause long enough to see it.", weight: 6)),
        (["phone", "call", "message", "letter"], DreamSymbol(name: "Signal", icon: "phone.fill", meaning: "Communication wants to happen in a more direct form.", weight: 8)),
        (["teeth", "mouth", "voice", "tongue"], DreamSymbol(name: "Voice", icon: "quote.bubble.fill", meaning: "Something unsaid is trying to become unavoidable.", weight: 7)),
        (["baby", "child", "family", "mother"], DreamSymbol(name: "Tenderness", icon: "figure.and.child.holdinghands", meaning: "A vulnerable part of the day needs care before performance.", weight: 6)),
        (["garden", "tree", "flower", "forest"], DreamSymbol(name: "Growth", icon: "leaf.fill", meaning: "Something quiet is already developing beneath the obvious story.", weight: 7))
    ]

    private static let headlines = [
        "Signal rising before noon",
        "A hidden door is already ajar",
        "Your atmosphere favors bold asks",
        "Something unfinished wants daylight",
        "The pattern is stranger than the obstacle",
        "Momentum returns through one small move",
        "A private pattern is finally showing its shape",
        "Today's mood wants a cleaner move"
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
        let seed = lowered.unicodeScalars.map(\.value).reduce(0, &+) &+ UInt32(mood.rawValue.unicodeScalars.map(\.value).reduce(0, &+)) &+ UInt32(capturedCount * 17)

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
        let leadSymbol = topSymbols.first
        let actionPrompt = unlockedForecast
            ? actionPrompt(seed: seed, mood: mood, leadSymbol: leadSymbol)
            : "Unlock Pro to reveal today's action ritual and recurring-symbol forecast."
        let summary: String

        if unlockedForecast {
            summary = unlockedSummary(seed: seed, mood: mood, topSymbols: topSymbols)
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

    private static func unlockedSummary(seed: UInt32, mood: DreamMood, topSymbols: [DreamSymbol]) -> String {
        let base = summaries[Int((seed / 7) % UInt32(summaries.count))]
        let leadSymbol = topSymbols.first?.name.lowercased() ?? "pattern"
        let secondarySymbol = topSymbols.dropFirst().first?.name.lowercased()
        let moodLine: String

        switch mood {
        case .calm:
            moodLine = "The calm tone matters here: the useful move is probably quieter than the problem."
        case .electric:
            moodLine = "The electric tone suggests momentum is available, but it will reward a clean first move."
        case .anxious:
            moodLine = "The anxious tone does not read as danger so much as heightened sensitivity to what needs attention."
        case .curious:
            moodLine = "The curious tone suggests the dream wants exploration, not a rushed conclusion."
        }

        if let secondarySymbol {
            return "\(base) \(leadSymbol.capitalized) is leading, with \(secondarySymbol) reinforcing the pattern. \(moodLine)"
        }

        return "\(base) \(leadSymbol.capitalized) is carrying most of the signal right now. \(moodLine)"
    }

    private static func actionPrompt(seed: UInt32, mood: DreamMood, leadSymbol: DreamSymbol?) -> String {
        let basePrompt = prompts[Int((seed / 5) % UInt32(prompts.count))]
        guard let leadSymbol else { return basePrompt }

        switch mood {
        case .calm:
            return "\(basePrompt) Let \(leadSymbol.name.lowercased()) guide the smallest useful version of that move."
        case .electric:
            return "\(basePrompt) Move before the \(leadSymbol.name.lowercased()) energy gets diluted."
        case .anxious:
            return "\(basePrompt) Keep the move gentle, but do not ignore the \(leadSymbol.name.lowercased()) cue."
        case .curious:
            return "\(basePrompt) Follow the \(leadSymbol.name.lowercased()) thread and see what opens."
        }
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
