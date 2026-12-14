import MobikiSDK
import UIKit

/// The API key and the venue Mobiki gave you.
enum Demo {
    static let apiKey = "YOUR_API_KEY"
    static let venueId = "YOUR_VENUE_ID"
}

@main
class AppDelegate: UIResponder, UIApplicationDelegate {
    var window: UIWindow?

    func application(
        _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
    ) -> Bool {
        Mobiki.configure(apiKey: Demo.apiKey)
        let window = UIWindow(frame: UIScreen.main.bounds)
        window.rootViewController = UINavigationController(rootViewController: ViewController())
        window.makeKeyAndVisible()
        self.window = window
        return true
    }
}
