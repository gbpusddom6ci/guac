import WidgetKit
import SwiftUI

struct LatestOmenWidget: Widget {
    let kind: String = "LatestOmenWidget"

    var body: some WidgetConfiguration {
        AppIntentConfiguration(
            kind: kind,
            intent: LatestOmenIntent.self,
            provider: LatestOmenTimelineProvider()
        ) { entry in
            LatestOmenWidgetView(entry: entry)
                .containerBackground(.fill.tertiary, for: .widget)
        }
        .supportedFamilies([.systemSmall, .systemMedium])
    }
}
