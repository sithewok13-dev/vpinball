import SwiftUI

enum CodeLanguage {
    case ini
    case log
    case vbscript

    var name: String {
        switch self {
        case .ini:
            return "ini"
        case .log:
            return "log"
        case .vbscript:
            return "visual-basic"
        }
    }

    var monacoType: String {
        switch self {
        case .ini:
            return "ini"
        case .log:
            return "plaintext"
        case .vbscript:
            return "vb"
        }
    }
}

struct CodeView: View {
    @Environment(\.presentationMode) var presentationMode

    @State var content: String = ""

    @State var showShare = false
    @State var shareSheetItems: [Any] = []

    let url: URL
    let language: CodeLanguage

    var allowsClear: Bool = false

    var body: some View {
        NavigationStack {
            CodeWebView(language: language,
                        code: content)
                .background(Color.editorBackground.ignoresSafeArea())
                .ignoresSafeArea()
                .navigationTitle(url.lastPathComponent)
                .navigationBarTitleDisplayMode(.inline)
                .codeToolbar(allowsClear: allowsClear,
                             onDone: handleDone,
                             onShare: handleShare,
                             onClear: handleClear)
        }
        .onAppear {
            handleAppear()
        }
        .sheet(isPresented: $showShare,
               content: {
                   ActivityViewControllerView(activityItems: $shareSheetItems,
                                              excludedActivityTypes: [.postToFacebook])
                       .presentationDetents([.medium])
                       .presentationDragIndicator(.hidden)
                       .ignoresSafeArea()
               })
    }

    func handleAppear() {
        if let data = try? Data(contentsOf: url) {
            content = String(decoding: data, as: UTF8.self)
        }
    }

    func handleDone() {
        presentationMode.wrappedValue.dismiss()
    }

    func handleShare() {
        shareSheetItems = [url]
        showShare = true
    }

    func handleClear() {
        do {
            let fileHandle = try FileHandle(forWritingTo: url)
            try fileHandle.truncate(atOffset: 0)
            fileHandle.closeFile()

            content = ""
        } catch {}
    }
}

#Preview {
    let url = URL(fileURLWithPath: VPinballManager.shared.getPath(.preferences)).appendingPathComponent("vpinball.log")

    return CodeView(url: url,
                    language: .log,
                    allowsClear: true)
}

private extension View {
    @ViewBuilder
    func codeToolbar(allowsClear: Bool,
                     onDone: @escaping () -> Void,
                     onShare: @escaping () -> Void,
                     onClear: @escaping () -> Void) -> some View
    {
        if #available(iOS 26, *) {
            toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    SheetCloseButton(action: onDone)
                }

                ToolbarItem(placement: .bottomBar) {
                    CodeShareButton(action: onShare)
                }

                ToolbarSpacer(.flexible, placement: .bottomBar)

                if allowsClear {
                    ToolbarItem(placement: .bottomBar) {
                        CodeClearButton(action: onClear)
                    }
                }
            }
        } else {
            toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    SheetCloseButton(action: onDone)
                }

                ToolbarItemGroup(placement: .bottomBar) {
                    CodeShareButton(action: onShare)

                    Spacer()

                    if allowsClear {
                        CodeClearButton(action: onClear)
                    }
                }
            }
        }
    }
}

private struct CodeShareButton: View {
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Image(systemName: "square.and.arrow.up")
        }
        .accessibilityLabel("Share")
    }
}

private struct CodeClearButton: View {
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Image(systemName: "trash")
        }
        .tint(.primary)
        .accessibilityLabel("Clear")
    }
}
