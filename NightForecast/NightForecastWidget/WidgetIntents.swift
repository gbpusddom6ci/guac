import AppIntents
import WidgetKit

struct LatestOmenIntent: WidgetConfigurationIntent {
    static var title: LocalizedStringResource { "Latest Omen" }
    static var description: IntentDescription { "Shows your most recent dream forecast on the home screen." }
}

struct WeeklySignalIntent: WidgetConfigurationIntent {
    static var title: LocalizedStringResource { "Weekly Signal" }
    static var description: IntentDescription { "Shows your weekly dream pattern at a glance." }
}
