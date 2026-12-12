import AppKit

// Genera un icono simple (fondo degradado + emoji) en todos los tamaños
// que necesita un .iconset, listo para iconutil.
// Uso: swift Scripts/make-icon.swift [carpeta_salida]

let outputDir = CommandLine.arguments.count > 1
    ? URL(fileURLWithPath: CommandLine.arguments[1])
    : URL(fileURLWithPath: "build/AppIcon.iconset")

try FileManager.default.createDirectory(at: outputDir, withIntermediateDirectories: true)

func drawIcon(size: CGFloat, to url: URL) throws {
    guard let rep = NSBitmapImageRep(
        bitmapDataPlanes: nil,
        pixelsWide: Int(size),
        pixelsHigh: Int(size),
        bitsPerSample: 8,
        samplesPerPixel: 4,
        hasAlpha: true,
        isPlanar: false,
        colorSpaceName: .deviceRGB,
        bytesPerRow: 0,
        bitsPerPixel: 0
    ), let context = NSGraphicsContext(bitmapImageRep: rep) else {
        fatalError("No se pudo crear el contexto de dibujo")
    }

    NSGraphicsContext.saveGraphicsState()
    NSGraphicsContext.current = context

    let rect = NSRect(x: 0, y: 0, width: size, height: size)
    let inset = size * 0.06
    let path = NSBezierPath(
        roundedRect: rect.insetBy(dx: inset, dy: inset),
        xRadius: size * 0.2,
        yRadius: size * 0.2
    )
    let gradient = NSGradient(colors: [.systemBlue, .systemIndigo])!
    gradient.draw(in: path, angle: -90)

    let emoji = "👋" as NSString
    let attributes: [NSAttributedString.Key: Any] = [
        .font: NSFont.systemFont(ofSize: size * 0.42)
    ]
    let emojiSize = emoji.size(withAttributes: attributes)
    emoji.draw(
        at: NSPoint(
            x: (size - emojiSize.width) / 2,
            y: (size - emojiSize.height) / 2
        ),
        withAttributes: attributes
    )

    NSGraphicsContext.restoreGraphicsState()

    guard let png = rep.representation(using: .png, properties: [:]) else {
        fatalError("No se pudo generar el PNG")
    }
    try png.write(to: url)
}

let entries: [(name: String, size: CGFloat)] = [
    ("icon_16x16", 16),
    ("icon_16x16@2x", 32),
    ("icon_32x32", 32),
    ("icon_32x32@2x", 64),
    ("icon_128x128", 128),
    ("icon_128x128@2x", 256),
    ("icon_256x256", 256),
    ("icon_256x256@2x", 512),
    ("icon_512x512", 512),
    ("icon_512x512@2x", 1024)
]

for entry in entries {
    let url = outputDir.appendingPathComponent("\(entry.name).png")
    try drawIcon(size: entry.size, to: url)
    print("Generado \(url.lastPathComponent)")
}
