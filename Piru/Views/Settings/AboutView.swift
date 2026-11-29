import SwiftUI

/// What Piru is for, where its data comes from, how reference text is written,
/// and where a person's own data lives. The disclaimer leads, as body text.
struct AboutView: View {
    var body: some View {
        List {
            Group {
                AboutDisclaimerSection()
                AboutSourcesSection(sources: AppSources.all)
                AboutOpenSourceSection()
                AboutKoreanBuildSection()
                AboutLicensesSection()
                AboutAIContentSection()
                AboutPrivacySection()
            }
            .listRowBackground(CardBackground())
        }
        .themedPage()
        .navigationTitle("About Piru")
        .inlineNavigationTitle()
    }
}

// MARK: - Korean build

/// K-Piru: who made this unofficial Korean build, and where its source and
/// releases live. Shown in every language, because the credits name people
/// whatever the interface is reading.
private struct AboutKoreanBuildSection: View {
    private enum Links {
        static let x = URL(string: "https://x.com/jiwxn4")!
        static let repository = URL(string: "https://github.com/exaqueGithb/K-Piru")!
    }

    var body: some View {
        Section {
            Link(destination: Links.x) {
                CaptionedRowLabel(
                    title: "X (Twitter)",
                    systemImage: "at",
                    caption: Text(verbatim: "@jiwxn4"),
                )
            }
            CaptionedRowLabel(
                title: "Discord",
                systemImage: "bubble.left.and.bubble.right",
                caption: Text(verbatim: "jiwxn3"),
            )
            Link(destination: Links.repository) {
                CaptionedRowLabel(
                    title: "K-Piru on GitHub",
                    systemImage: "chevron.left.forwardslash.chevron.right",
                    caption: Text("Source code and releases for this Korean build."),
                )
            }
        } header: {
            Text("Korean Build")
        } footer: {
            Text("The Korean localization and this Android build are by Cleo, an unofficial companion to Piru. Piru itself is by Kirika.")
        }
    }
}

// MARK: - AI-assisted content

private struct AboutAIContentSection: View {
    var body: some View {
        Section {
            Text("Some reference text was drafted with AI assistance and reviewed before publication. AI output is not treated as evidence. Quantitative and safety-critical claims are checked against identified sources, which are listed on each substance page.")
                .fixedSize(horizontal: false, vertical: true)
        } header: {
            Text("AI-Assisted Content")
        }
    }
}

#Preview {
    NavigationStack { AboutView() }
}
