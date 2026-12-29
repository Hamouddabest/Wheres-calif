import AppKit
let size = 1024
let image = NSImage(size: NSSize(width: size, height: size))
image.lockFocus()
let rect = NSRect(x: 0, y: 0, width: size, height: size)
NSGradient(colors: [NSColor(calibratedRed: 0.10, green: 0.04, blue: 0.28, alpha: 1), NSColor(calibratedRed: 0.48, green: 0.10, blue: 0.78, alpha: 1), NSColor(calibratedRed: 0.06, green: 0.03, blue: 0.18, alpha: 1)])!.draw(in: rect, angle: 45)
let glyph = NSImage(systemSymbolName: "shield.lefthalf.filled", accessibilityDescription: nil)!.withSymbolConfiguration(NSImage.SymbolConfiguration(pointSize: 470, weight: .bold))!
NSColor.white.set()
glyph.draw(in: NSRect(x: 277, y: 330, width: 470, height: 470))
let title = "WC" as NSString
let attrs: [NSAttributedString.Key: Any] = [.font: NSFont.systemFont(ofSize: 145, weight: .heavy), .foregroundColor: NSColor.white]
let textSize = title.size(withAttributes: attrs)
title.draw(at: NSPoint(x: (CGFloat(size)-textSize.width)/2, y: 120), withAttributes: attrs)
image.unlockFocus()
let rep = NSBitmapImageRep(data: image.tiffRepresentation!)!
try rep.representation(using: .png, properties: [:])!.write(to: URL(fileURLWithPath: CommandLine.arguments[1]))
