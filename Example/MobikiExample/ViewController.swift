import MobikiSDK
import UIKit

/// Opens the map, whole or on a room, and lists what its delegate hears.
class ViewController: UIViewController, MobikiMapDelegate {
    private let room = UITextField()
    private let log = UITextView()

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Mobiki SDK \(Mobiki.version)"
        view.backgroundColor = .systemBackground
        room.placeholder = "Room ID (optional)"
        room.borderStyle = .roundedRect
        room.keyboardType = .numberPad
        log.isEditable = false
        log.font = .monospacedSystemFont(ofSize: 12, weight: .regular)
        log.backgroundColor = .secondarySystemBackground
        var look = UIButton.Configuration.filled()
        look.title = "Open the map"
        let open = UIButton(configuration: look, primaryAction: UIAction { [weak self] _ in self?.openMap() })

        let stack = UIStackView(arrangedSubviews: [room, open, log])
        stack.axis = .vertical
        stack.spacing = 12
        stack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stack)
        let safe = view.safeAreaLayoutGuide
        NSLayoutConstraint.activate([
            stack.topAnchor.constraint(equalTo: safe.topAnchor, constant: 20),
            stack.leadingAnchor.constraint(equalTo: safe.leadingAnchor, constant: 20),
            stack.trailingAnchor.constraint(equalTo: safe.trailingAnchor, constant: -20),
            stack.bottomAnchor.constraint(equalTo: safe.bottomAnchor, constant: -20),
        ])
    }

    private func openMap() {
        let id = room.text ?? ""
        let map = MobikiMapViewController(venueId: Demo.venueId, selectedRoomId: id.isEmpty ? nil : id)
        map.delegate = self
        navigationController?.pushViewController(map, animated: true)
    }

    private func note(_ line: String) { log.text += line + "\n" }

    // MARK: MobikiMapDelegate (every method is optional)

    func mapDidLoad(venueId: String) { note("loaded \(venueId)") }
    func mapDidSelectRoom(_ room: MobikiRoom) { note("room \(room.id) \(room.name)") }
    func mapDidFindRoute(_ route: MobikiRoute) { note("route \(Int(route.distanceMeters)) m") }
    func mapDidFail(error: Error) { note("error: \(error.localizedDescription)") }
}
