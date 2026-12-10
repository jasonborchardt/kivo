import KivoCore
import KivoUI
import SwiftUI

/// File info over a title's page: each line's label and value
/// (FileInfoRow), laid out as Stream info's panel is. It scrolls with the
/// remote, since a file can have many tracks, and long values wrap.
struct FileInfoPanel: View {
    let facts: FileFacts
    @Environment(\.kivoPalette) private var palette

    var body: some View {
        ScrollView {
            Grid(alignment: .leadingFirstTextBaseline, horizontalSpacing: KivoTokens.spacing * 10, verticalSpacing: KivoTokens.spacing * 3) {
                ForEach(FileInfoRow.rows(facts)) { row in
                    GridRow {
                        Text(row.label)
                            .foregroundStyle(palette.textMuted)
                        Text(row.value)
                            .fixedSize(horizontal: false, vertical: true)
                    }
                }
            }
            .font(.callout)
            .padding(.horizontal, KivoTokens.spacing * 20)
            .padding(.vertical, KivoTokens.spacing * 10)
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        // Text takes no focus, so the scroll view takes it to move with the remote.
        .focusable()
        .navigationTitle(String(localized: "File info"))
    }
}
