
import SwiftUI
import UIKit

struct CodeDisplay: View {
    @Environment(CtdViewmodel.self) private var appVm
    @Environment(AppTheme.self) private var theme
    @State private var copied = false

    var body: some View {
        if let code = appVm.account?.partnerInfo.code {
            HStack(spacing: 12) {
                Text(code)
                    .font(.system(.body, design: .monospaced))
                    .fontWeight(.semibold)
                    .foregroundStyle(.white)
                    .textSelection(.enabled)
                    .lineLimit(1)
                    .minimumScaleFactor(0.75)

                Spacer(minLength: 4)

                Button {
                    UIPasteboard.general.string = code
                    copied = true
                } label: {
                    Label(copied ? "Copied" : "Copy", systemImage: copied ? "checkmark" : "doc.on.doc")
                }
                .tint(theme.accentColor)

                ShareLink(item: code) {
                    Image(systemName: "square.and.arrow.up")
                        .foregroundStyle(Color.white)
                }
                .accessibilityLabel("Share code")
            }
    }
    }
}

