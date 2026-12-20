import Foundation
import CoreGraphics
import ImageIO
import UniformTypeIdentifiers

// The exact raven path and colours used by the original website's gold raven logo.
let directory = URL(fileURLWithPath: "ios/App/App/Assets.xcassets/AppIcon.appiconset", isDirectory: true)
try FileManager.default.createDirectory(at: directory, withIntermediateDirectories: true)
let context = CGContext(data: nil, width: 1024, height: 1024, bitsPerComponent: 8, bytesPerRow: 4096, space: CGColorSpaceCreateDeviceRGB(), bitmapInfo: CGImageAlphaInfo.noneSkipLast.rawValue)!
func color(_ r: CGFloat, _ g: CGFloat, _ b: CGFloat) {
    context.setFillColor(red: r / 255, green: g / 255, blue: b / 255, alpha: 1)
}
context.translateBy(x: 0, y: 1024)
context.scaleBy(x: 16, y: -16)
color(25, 38, 58)
context.fill(CGRect(x: 0, y: 0, width: 64, height: 64))
color(230, 189, 112)
let raven = CGMutablePath()
raven.move(to: CGPoint(x: 8, y: 49))
raven.addLine(to: CGPoint(x: 24, y: 32))
raven.addCurve(to: CGPoint(x: 43, y: 14), control1: CGPoint(x: 21, y: 19), control2: CGPoint(x: 31, y: 10))
raven.addLine(to: CGPoint(x: 54, y: 19))
raven.addLine(to: CGPoint(x: 42, y: 24))
raven.addCurve(to: CGPoint(x: 29, y: 44), control1: CGPoint(x: 46, y: 35), control2: CGPoint(x: 40, y: 43))
raven.addLine(to: CGPoint(x: 13, y: 55))
raven.addLine(to: CGPoint(x: 17, y: 45))
raven.closeSubpath()
context.addPath(raven)
context.fillPath()
color(16, 26, 43)
context.fillEllipse(in: CGRect(x: 37, y: 17, width: 4, height: 4))
let png = directory.appendingPathComponent("AppIcon.png")
let writer = CGImageDestinationCreateWithURL(png as CFURL, UTType.png.identifier as CFString, 1, nil)!
CGImageDestinationAddImage(writer, context.makeImage()!, nil)
guard CGImageDestinationFinalize(writer) else { fatalError("Unable to write app icon") }
let contents: [String: Any] = ["images": [["filename": "AppIcon.png", "idiom": "universal", "platform": "ios", "size": "1024x1024"]], "info": ["author": "xcode", "version": 1]]
let json = try JSONSerialization.data(withJSONObject: contents, options: [.prettyPrinted, .sortedKeys])
try json.write(to: directory.appendingPathComponent("Contents.json"), options: .atomic)
print("Generated opaque 1024x1024 original-raven iOS icon.")
