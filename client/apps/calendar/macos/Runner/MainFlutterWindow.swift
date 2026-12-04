import Cocoa
import FlutterMacOS

class MainFlutterWindow: NSWindow {
  private let dockIcon = DailyDockIcon()

  override func awakeFromNib() {
    let flutterViewController = FlutterViewController()
    let windowFrame = self.frame
    self.contentViewController = flutterViewController
    self.setFrame(windowFrame, display: true)

    RegisterGeneratedPlugins(registry: flutterViewController)

    super.awakeFromNib()
    dockIcon.start()
  }
}

final class DailyDockIcon {
  private var observer: NSObjectProtocol?

  deinit {
    if let observer { NotificationCenter.default.removeObserver(observer) }
  }

  func start() {
    update()
    observer = NotificationCenter.default.addObserver(
      forName: .NSCalendarDayChanged, object: nil, queue: .main
    ) { [weak self] _ in
      self?.update()
    }
  }

  private func update() {
    let day = Calendar.current.component(.day, from: Date())
    let prefix = Bundle.main.bundleIdentifier?.hasSuffix(".dev") == true ? "dev" : ""
    guard let image = NSImage(named: "\(prefix)DockDay\(day)") else { return }
    NSApp.applicationIconImage = image
  }
}
