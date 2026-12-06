import AppKit

/// Makes the Delete key alone move Finder's selection to the Trash, like ⌘Delete. Only while
/// Finder is in front and nothing is being typed: renaming, searching or a Go to Folder field keep
/// their normal Delete. Works by adding ⌘ to the key press, so Finder does its own Move to Trash
/// (with its undo and its sound). Needs the Accessibility permission the assistant already has.
final class DeleteKeyTrash {
    static let shared = DeleteKeyTrash()
    private var tap: CFMachPort?
    private var source: CFRunLoopSource?
    static let deleteKey: Int64 = 51

    var isRunning: Bool { tap != nil }

    func setEnabled(_ enabled: Bool) {
        if enabled { start() } else { stop() }
    }

    private func start() {
        guard tap == nil, AXIsProcessTrusted() else { return }
        let mask = CGEventMask(1 << CGEventType.keyDown.rawValue) | CGEventMask(1 << CGEventType.keyUp.rawValue)
        guard let tap = CGEvent.tapCreate(tap: .cgSessionEventTap, place: .headInsertEventTap, options: .defaultTap,
                                          eventsOfInterest: mask, callback: { _, type, event, _ in
            if type == .tapDisabledByTimeout || type == .tapDisabledByUserInput {
                if let tap = DeleteKeyTrash.shared.tap { CGEvent.tapEnable(tap: tap, enable: true) }
                return Unmanaged.passUnretained(event)
            }
            if DeleteKeyTrash.shouldTrash(event) { event.flags.insert(.maskCommand) }
            return Unmanaged.passUnretained(event)
        }, userInfo: nil) else { return }
        self.tap = tap
        source = CFMachPortCreateRunLoopSource(nil, tap, 0)
        CFRunLoopAddSource(CFRunLoopGetMain(), source, .commonModes)
        CGEvent.tapEnable(tap: tap, enable: true)
    }

    private func stop() {
        if let source { CFRunLoopRemoveSource(CFRunLoopGetMain(), source, .commonModes) }
        if let tap { CGEvent.tapEnable(tap: tap, enable: false); CFMachPortInvalidate(tap) }
        tap = nil; source = nil
    }

    /// The key press carries none of ⌘⌥⌃⇧ and Finder has a file selection in focus, not a text field.
    private static func shouldTrash(_ event: CGEvent) -> Bool {
        guard event.getIntegerValueField(.keyboardEventKeycode) == deleteKey,
              event.flags.intersection([.maskCommand, .maskAlternate, .maskControl, .maskShift]).isEmpty,
              let front = NSWorkspace.shared.frontmostApplication, front.bundleIdentifier == "com.apple.finder" else { return false }
        return !typing(in: front.processIdentifier)
    }

    static let textRoles: Set<String> = ["AXTextField", "AXTextArea", "AXComboBox", "AXSearchField"]
    /// Whether Finder's focused element takes text. Unknown counts as typing, to be safe.
    private static func typing(in pid: pid_t) -> Bool {
        let app = AXUIElementCreateApplication(pid)
        AXUIElementSetMessagingTimeout(app, 0.1)
        var focused: CFTypeRef?
        guard AXUIElementCopyAttributeValue(app, kAXFocusedUIElementAttribute as CFString, &focused) == .success,
              let element = focused else { return true }
        var role: CFTypeRef?, subrole: CFTypeRef?, editable: CFTypeRef?
        AXUIElementCopyAttributeValue(element as! AXUIElement, kAXRoleAttribute as CFString, &role)
        AXUIElementCopyAttributeValue(element as! AXUIElement, kAXSubroleAttribute as CFString, &subrole)
        AXUIElementCopyAttributeValue(element as! AXUIElement, "AXEditable" as CFString, &editable)
        if let role = role as? String, textRoles.contains(role) { return true }
        if let subrole = subrole as? String, subrole == "AXSearchField" || subrole == "AXSecureTextField" { return true }
        return (editable as? Bool) == true
    }
}
