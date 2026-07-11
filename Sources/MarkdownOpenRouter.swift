import Cocoa

@main
final class MarkdownOpenRouter: NSObject, NSApplicationDelegate {
    private var handledOpenEvent = false

    static func main() {
        let app = NSApplication.shared
        let delegate = MarkdownOpenRouter()
        app.delegate = delegate
        app.setActivationPolicy(.accessory)
        app.run()
    }

    func applicationDidFinishLaunching(_ notification: Notification) {
        DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
            if !self.handledOpenEvent {
                NSApp.terminate(nil)
            }
        }
    }

    func application(_ sender: NSApplication, openFiles filenames: [String]) {
        handledOpenEvent = true

        for filename in filenames {
            let fileURL = URL(fileURLWithPath: filename)
                .resolvingSymlinksInPath()
                .standardizedFileURL
            route(fileURL)
        }

        sender.reply(toOpenOrPrint: .success)

        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
            NSApp.terminate(nil)
        }
    }

    private func route(_ fileURL: URL) {
        if isInsideObsidianVault(fileURL) {
            openInObsidian(fileURL)
        } else {
            openInVSCode(fileURL)
        }
    }

    private func isInsideObsidianVault(_ fileURL: URL) -> Bool {
        let fileManager = FileManager.default
        var directory = fileURL.deletingLastPathComponent()

        while true {
            let markerURL = directory.appendingPathComponent(
                ".obsidian",
                isDirectory: true
            )
            var isDirectory: ObjCBool = false

            if fileManager.fileExists(
                atPath: markerURL.path,
                isDirectory: &isDirectory
            ), isDirectory.boolValue {
                return true
            }

            let parentDirectory = directory.deletingLastPathComponent()
            if parentDirectory.path == directory.path {
                return false
            }

            directory = parentDirectory
        }
    }

    private func openInObsidian(_ fileURL: URL) {
        var components = URLComponents()
        components.scheme = "obsidian"
        components.host = "open"
        components.queryItems = [
            URLQueryItem(name: "path", value: fileURL.path)
        ]

        guard let obsidianURL = components.url,
              NSWorkspace.shared.open(obsidianURL) else {
            showAlert(
                title: "Unable to Open Obsidian",
                message: "Make sure Obsidian is installed and has registered the obsidian:// URL scheme."
            )
            return
        }
    }

    private func openInVSCode(_ fileURL: URL) {
        guard let vscodeAppURL = NSWorkspace.shared.urlForApplication(
            withBundleIdentifier: "com.microsoft.VSCode"
        ) else {
            showAlert(
                title: "Unable to Open Visual Studio Code",
                message: "Install Visual Studio Code and try again."
            )
            return
        }

        let configuration = NSWorkspace.OpenConfiguration()
        configuration.activates = true

        NSWorkspace.shared.open(
            [fileURL],
            withApplicationAt: vscodeAppURL,
            configuration: configuration
        )
    }

    private func showAlert(title: String, message: String) {
        let alert = NSAlert()
        alert.messageText = title
        alert.informativeText = message
        alert.alertStyle = .warning
        alert.runModal()
    }
}
