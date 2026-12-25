import Cocoa
import FlutterMacOS

class MainFlutterWindow: NSWindow {
  override func awakeFromNib() {
    let flutterViewController = FlutterViewController()
    self.contentViewController = flutterViewController

    RegisterGeneratedPlugins(registry: flutterViewController)

    // Phase 0: a small desktop window that matches the popover layout.
    // Phase 3 will replace this with a menu-bar item + popover.
    self.title = "LumoraX"
    self.setContentSize(NSSize(width: 360, height: 300))
    self.center()

    super.awakeFromNib()
  }
}
