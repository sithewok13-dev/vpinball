import SwiftUI
import UniformTypeIdentifiers

extension Color {
    static let darkBlack = Color(hex: 0x0C0C0C)
    static let lightBlack = Color(hex: 0x101010)
    static let subtitle = Color.primary.opacity(0.7)
    static let editorBackground = Color(UIColor { traits in
        traits.userInterfaceStyle == .dark ? UIColor(Color(hex: 0x1E1E1E)) : UIColor(Color(hex: 0xFFFFFE))
    })

    static let vpxRed = Color(hex: 0xFD251D)
    static let vpxDarkYellow = Color(hex: 0xFEF716)

    static let vpxAccent = Color(UIColor { traits in
        traits.userInterfaceStyle == .dark
            ? UIColor(Color.vpxDarkYellow)
            : UIColor(Color(hex: 0xC8161C))
    })

    init(hex: UInt) {
        self.init(
            red: Double((hex >> 16) & 0xFF) / 255.0,
            green: Double((hex >> 8) & 0xFF) / 255.0,
            blue: Double(hex & 0xFF) / 255.0
        )
    }
}

extension String {
    var cstring: UnsafePointer<CChar> {
        (self as NSString).cString(using: String.Encoding.utf8.rawValue)!
    }
}

extension UTType {
    static var vpx: UTType {
        UTType(exportedAs: "org.vpinball.vpx")
    }

    static var vpxz: UTType {
        UTType(exportedAs: "org.vpinball.vpxz")
    }

    static var vpz: UTType {
        UTType(exportedAs: "org.vpinball.vpz")
    }

    static var directb2s: UTType {
        UTType(importedAs: "org.vpinball.directb2s")
    }

    static var vbscript: UTType {
        UTType(importedAs: "org.vpinball.vbs")
    }
}

extension View {
    func blinkEffect(interval: TimeInterval = 0.75) -> some View {
        modifier(BlinkEffect(interval: interval))
    }

    func gradientEffect(icon: String, contentMode: ContentMode) -> some View {
        modifier(GradientEffect(icon: icon,
                                contentMode: contentMode))
    }

    @ViewBuilder
    func glassPanel(cornerRadius: CGFloat) -> some View {
        if #available(iOS 26, *) {
            glassEffect(.regular, in: .rect(cornerRadius: cornerRadius, style: .continuous))
        } else {
            background(.regularMaterial, in: .rect(cornerRadius: cornerRadius, style: .continuous))
        }
    }

    /// Liquid Glass button style on iOS 26, bordered before it.
    @ViewBuilder
    func glassButtonStyle() -> some View {
        if #available(iOS 26, *) {
            buttonStyle(.glass)
        } else {
            buttonStyle(.bordered)
        }
    }

    /// Hard bottom scroll edge, hidden, on iOS 26 (no scroll edge effects before it).
    @ViewBuilder
    func hiddenBottomScrollEdge() -> some View {
        if #available(iOS 26, *) {
            scrollEdgeEffectStyle(.hard, for: .bottom)
                .scrollEdgeEffectHidden(true, for: .bottom)
        } else {
            self
        }
    }
}

/// A sheet's close button: the system's close role on iOS 26, "Done" before it.
struct SheetCloseButton: View {
    let action: () -> Void

    var body: some View {
        if #available(iOS 26, *) {
            Button(role: .close, action: action)
        } else {
            Button(action: action) {
                Text("Done")
                    .bold()
            }
        }
    }
}
