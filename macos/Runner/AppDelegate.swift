import Cocoa
import FlutterMacOS

@main
class AppDelegate: FlutterAppDelegate {
  override func applicationShouldTerminateAfterLastWindowClosed(_ sender: NSApplication) -> Bool {
    return false
  }

  override func applicationSupportsSecureRestorableState(_ app: NSApplication) -> Bool {
    return true
  }

  override func applicationShouldHandleReopen(_ sender: NSApplication, hasVisibleWindows flag: Bool) -> Bool {
    if !flag {
<<<<<<< HEAD
      for window in NSApp.windows {
        if !window.isVisible {
          window.setIsVisible(true)
        }
        window.makeKeyAndOrderFront(self)
=======
      let mainWindow = NSApp.windows.first(where: { $0 is MainFlutterWindow })
      if let mainWindow {
        mainWindow.setIsVisible(true)
        mainWindow.makeKeyAndOrderFront(self)
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
        NSApp.activate(ignoringOtherApps: true)
      }
    }
    return true
  }
}
