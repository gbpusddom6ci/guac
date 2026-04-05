import WidgetKit
import SwiftUI

struct WeeklySignalWidget: Widget {
    let kind: String = "WeeklySignalWidget"

    var body: some WidgetConfiguration {
        AppIntentConfiguration(
            kind: kind,
            intent: WeeklySignalIntent.self,
            provider: WeeklySignalTimelineProvider()
        ) { entry in
            WeeklySignalWidgetView(entry: entry)
                .containerBackground(.fill.tertiary, for: .widget)
        }
        .supportedFamilies([.systemMedium])
    }
}
