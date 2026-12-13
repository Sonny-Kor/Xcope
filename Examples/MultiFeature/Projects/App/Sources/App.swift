import SwiftUI
import FeatureHome
import FeatureProfile
import FeatureSettings

@main
struct MultiFeatureApp: App {
    var body: some Scene {
        WindowGroup {
            TabView {
                Text(FeatureHome.name)
                Text(FeatureProfile.name)
                Text(FeatureSettings.name)
            }
        }
    }
}
