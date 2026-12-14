# Mobiki Indoor Map SDK — iOS

Indoor navigation SDK for iOS. Drop in a single view controller and get a
fully working indoor map with Bluetooth positioning, pathfinding, and
turn-by-turn directions.

Distributed as a binary XCFramework via Swift Package Manager. The source
code lives in a private repository; this repository hosts only the public
API and the binary release.

---

## Requirements

| | Minimum |
|---|---|
| iOS | 16.0 |
| Xcode | 15+ |
| Swift | 5.9 |

---

## Installation — Swift Package Manager

In Xcode: **File → Add Package Dependencies**

```
https://github.com/Mobiki/mobiki-map-sdk
```

Pin to **Up to Next Major Version** from `1.0.0`.

Or add to `Package.swift`:

```swift
dependencies: [
    .package(url: "https://github.com/Mobiki/mobiki-map-sdk", from: "1.1.0")
]
```

---

## Setup

Call `configure` once at app launch — before any map is shown:

```swift
// AppDelegate.swift
import MobikiSDK

func application(_ application: UIApplication,
                 didFinishLaunchingWithOptions ...) -> Bool {
    Mobiki.configure(apiKey: "YOUR_API_KEY")
    return true
}
```

> Your API key is provided by Mobiki and opens your venues only. Contact
> **support@mobiki.uk** to get one, with the venue IDs it is for.

Add to your app's `Info.plist`, each with your own wording:
`NSLocationWhenInUseUsageDescription`, `NSBluetoothAlwaysUsageDescription`,
`NSMotionUsageDescription`.

The simulator is supported on Apple-silicon Macs.

---

## Usage

### Scenario 1 — Open map (browse only)

```swift
import MobikiSDK

let mapVC = MobikiMapViewController(venueId: "YOUR_VENUE_ID")
mapVC.delegate = self
navigationController?.pushViewController(mapVC, animated: true)
```

### Scenario 2 — Open map with a room pre-selected

```swift
let mapVC = MobikiMapViewController(
    venueId: "YOUR_VENUE_ID",
    selectedRoomId: "store_042"
)
mapVC.delegate = self
navigationController?.pushViewController(mapVC, animated: true)
```

The map opens, scrolls to the right floor, highlights the room, and draws
a route from the user's current position (or venue gate if there is no
Bluetooth fix yet).

### Scenario 3 — From-To navigation

```swift
let mapVC = MobikiMapViewController(venueId: "YOUR_VENUE_ID")
mapVC.delegate = self
navigationController?.pushViewController(mapVC, animated: true)

func mapDidLoad(venueId: String) {
    mapVC.navigate(from: "entrance_001", to: "store_042")
}
```

---

## Delegate

```swift
extension YourViewController: MobikiMapDelegate {
    func mapDidLoad(venueId: String) { }
    func mapDidSelectRoom(_ room: MobikiRoom) { }
    func mapDidPreselectRoom(_ room: MobikiRoom, routeSource: MobikiRouteSource) { }
    func mapDidFindRoute(_ route: MobikiRoute) { }
    func mapDidFail(error: Error) { }
}
```

All delegate methods are optional.

---

## Configuration

```swift
var config = MobikiConfig()
config.tintColor                = .systemBlue
config.language                 = "tr"
config.defaultRouteType         = .stepFree
config.kioskMode                = false
config.floorSelectorPosition    = .leading       // .leading | .trailing | .hidden
config.floorSelectorButtonSize  = 36
config.routeTypePickerEnabled   = true           // false → drive route type from your own UI
config.routeAnimationEnabled    = true

Mobiki.configure(apiKey: "YOUR_API_KEY", config: config)
```

### Mobiki's own services

Off unless you turn them on:

```swift
config.accountsEnabled          = true   // Mobiki accounts: sign-up button, account page
config.announcementsEnabled     = true   // the venue's announcements (bell)
config.assistantEnabled         = true   // Kawa, the venue's assistant
config.usageReportingEnabled    = true   // usage statistics for the venue
```

### Route types

| Value | Description |
|---|---|
| `.fast` | Shortest path (default) |
| `.stairs` | Prefer stairs |
| `.elevator` | Prefer elevator |
| `.stepFree` | No stairs or escalators (wheelchair) |
| `.freight` | Freight elevators only |

### Driving the engine from custom UI

If you turn off the SDK's built-in chrome
(`floorSelectorPosition == .hidden`, `routeTypePickerEnabled == false`),
use the public APIs to drive everything from your own buttons:

```swift
mapVC.setRouteType(.elevator)
mapVC.selectRoom(roomId: "5012")
mapVC.navigateTo(roomId: "5012")
mapVC.navigate(from: "1010", to: "5012")
```

You can also embed the SDK-rendered controls in your own container
instead of disabling them:

```swift
mapVC.floorSelectorView?.translatesAutoresizingMaskIntoConstraints = false
myCustomContainer.addSubview(mapVC.floorSelectorView!)
NSLayoutConstraint.activate([...])
```

---

## Models

### `MobikiRoom`
```swift
room.id        // String
room.name      // String
room.floor     // Int
room.category  // String?
```

### `MobikiRoute`
```swift
route.source          // MobikiRouteSource
route.toRoom          // MobikiRoom
route.distanceMeters  // Double
route.steps           // [MobikiRouteStep]
```

### `MobikiRouteSource`
```swift
.currentLocation
.gate
.room(MobikiRoom)
```

### `MobikiRouteStep`
```swift
step.instruction      // String
step.distanceMeters   // Double
step.floor            // Int
```

---

## Example app

`Example/MobikiExample.xcodeproj` consumes the SDK through this package. Put
your API key and venue ID at the top of
`Example/MobikiExample/AppDelegate.swift`, then run it.

---

## Data and privacy

The SDK sends to `api.mobiki.uk`, over HTTPS:

- your API key and the ID of the venue that is opened, to download its map and
  directory, and its ordinary web address (IP) as any server sees it;
- with `usageReportingEnabled`: the words searched and the companies,
  categories and routes opened, with a random ID of the install;
- with `assistantEnabled`: the questions the visitor asks;
- with `accountsEnabled`: what the visitor enters to sign up and keeps in the
  account;
- with `quantumEnabled`: air pressure readings with the floor they were taken
  on, and a random ID of the install;
- with `quantumEnabled` and `usageReportingEnabled`: the device model and iOS
  version as well.

Street maps around a venue come from OpenFreeMap (`tiles.openfreemap.org`),
which sees the area shown and the device's IP address. The framework carries
a privacy manifest (`PrivacyInfo.xcprivacy`).

---


## Errors

| Error | Cause |
|---|---|
| `invalidApiKey` | API key not recognised or inactive |
| `licenseExpired` | License period ended |
| `venueNotFound` | No such venue, or the API key is not for it |
| `networkUnavailable` | No internet connection |

---

## Support

**Email:** support@mobiki.uk
**Web:** https://mobiki.uk

---

## Licence

Free to download and to build into your applications; the Mobiki service and
venue data need an API key. See [LICENSE.txt](LICENSE.txt) and
[THIRD-PARTY-NOTICES.txt](THIRD-PARTY-NOTICES.txt).
