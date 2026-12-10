import KivoUI
import SwiftUI

/// A detail page's details line, with the selected version's quality boxed
/// after its first parts: "2024 [4K] [DOLBY VISION] · 2h 46m · PG-13 ·
/// Drama". Without badges it's the parts alone, as before.
struct DetailsLine: View {
    let parts: [String]
    var badges: [String] = []
    /// How many of the parts come before the badges (DetailWords.badgesFollow).
    var after = 0

    var body: some View {
        if badges.isEmpty {
            Text(parts.joined(separator: " · "))
        } else {
            let lead = parts.prefix(after)
            let rest = parts.dropFirst(after)
            HStack(alignment: .firstTextBaseline, spacing: KivoTokens.spacing * 2) {
                if !lead.isEmpty {
                    Text(lead.joined(separator: " · "))
                }
                ForEach(badges, id: \.self) { badge in
                    Text(badge)
                        .textCase(.uppercase)
                        .textScale(.secondary)
                        .fontWeight(.semibold)
                        .padding(.horizontal, KivoTokens.spacing)
                        .padding(.vertical, KivoTokens.spacing / 2)
                        .overlay {
                            RoundedRectangle(cornerRadius: KivoTokens.spacing).strokeBorder(.foreground, lineWidth: 1)
                        }
                        .accessibilityLabel(Text(badge))
                }
                if !rest.isEmpty {
                    Text("· " + rest.joined(separator: " · "))
                }
            }
            .accessibilityElement(children: .combine)
        }
    }
}
