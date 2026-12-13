import SwiftUI
import FeatureHome
import FeatureSetting

@main
struct SampleApp: App {
    var body: some Scene {
        WindowGroup {
            VStack {
                Text(HomeViewModel().title)
                Text(SettingViewModel().host)
            }
        }
    }
}

enum AppInfo {
    static let name = "SampleApp"
}
