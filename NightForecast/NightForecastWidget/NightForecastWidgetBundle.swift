import WidgetKit
import SwiftUI

@main
struct NightForecastWidgetBundle: WidgetBundle {
    var body: some Widget {
        LatestOmenWidget()
        WeeklySignalWidget()
        CompactOmenLockWidget()
        StreakLockWidget()
    }
}
}
