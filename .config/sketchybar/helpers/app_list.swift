// Lists the currently running "regular" macOS apps — the ones that appear in
// the Dock and the Cmd-Tab switcher — so the bar can render a flat taskbar of
// open apps (replacing the old AeroSpace per-workspace window query).
//
// Output: one "AppName|isFront|bundleId" line per app, ordered by process id so the row
// stays stable as focus moves (only the highlight changes, icons don't shuffle).
// isFront is 1 for the frontmost app, 0 otherwise, e.g.
// "Ghostty|1|com.mitchellh.ghostty". The bundle id lets the bar launch apps
// whose process name differs from the .app name (e.g. VS Code is "Code").
// Names shared by several processes (e.g. one qemu per Android emulator) get a
// "#pid" suffix so each instance is its own taskbar item.
//
// `app_list --activate <AppName>` instead focuses that running app, for apps
// with no bundle id that `open -b`/`open -a` can't target (e.g. the Android
// emulator, a bare qemu process). macOS silently ignores activate() for those
// (while still reporting success), so it falls back to the Accessibility API (needs the caller, i.e.
// sketchybar, to have the Accessibility grant).
//
// Listing needs no special permissions — NSWorkspace.runningApplications requires no
// Accessibility/Automation grant. Build:
//   swiftc -O app_list.swift -o app_list

import Cocoa

let ws = NSWorkspace.shared
let front = ws.frontmostApplication?.processIdentifier

let apps = ws.runningApplications
    .filter { $0.activationPolicy == .regular }
    .sorted { $0.processIdentifier < $1.processIdentifier }

let names = apps.map { $0.localizedName ?? "" }
func label(_ i: Int) -> String {
    names.filter { $0 == names[i] }.count > 1 ? "\(names[i])#\(apps[i].processIdentifier)" : names[i]
}

let args = CommandLine.arguments
if args.count == 3, args[1] == "--activate" {
    guard let i = apps.indices.first(where: { label($0) == args[2] }) else { exit(1) }
    let target = apps[i]
    if target.activate() && target.bundleIdentifier != nil { exit(0) }
    let ax = AXUIElementCreateApplication(target.processIdentifier)
    exit(AXUIElementSetAttributeValue(ax, kAXFrontmostAttribute as CFString, kCFBooleanTrue) == .success ? 0 : 1)
}

for (i, app) in apps.enumerated() {
    guard !names[i].isEmpty else { continue }
    let name = label(i)
    let isFront = (app.processIdentifier == front) ? "1" : "0"
    print("\(name)|\(isFront)|\(app.bundleIdentifier ?? "")")
}
