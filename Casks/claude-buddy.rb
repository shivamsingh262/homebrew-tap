cask "claude-buddy" do
  version "0.1.0"
  sha256 "4a245a1bf2dce3c4eb629e3790177cc4ea6a6e05e7dd597f0c41e8032ad82333"

  url "https://github.com/shivamsingh262/claude-buddy/releases/download/v#{version}/ClaudeBuddy-#{version}.zip"
  name "Claude Buddy"
  desc "Animated desktop character that shows what your Claude Code sessions are doing"
  homepage "https://github.com/shivamsingh262/claude-buddy"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "ClaudeBuddy-#{version}/ClaudeBuddy.app"

  uninstall quit: "dev.shivam.ClaudeBuddy"

  zap trash: [
    "~/.claude-buddy",
    "~/Library/Preferences/dev.shivam.ClaudeBuddy.plist",
  ]

  caveats <<~EOS
    Claude Buddy is not notarized, so macOS blocks its first launch. Clear the quarantine flag:
      xattr -dr com.apple.quarantine "#{appdir}/ClaudeBuddy.app"
    or right-click the app in Finder and choose Open.

    To connect Claude Code, open Claude Buddy and use Setup & Health… in its menu, or run:
      "#{appdir}/ClaudeBuddy.app/Contents/Resources/scripts/install-hooks.sh"
    It shows the change to ~/.claude/settings.json and asks before writing it.

    Before `brew uninstall --zap`, remove the hooks first:
      "#{appdir}/ClaudeBuddy.app/Contents/Resources/scripts/uninstall-hooks.sh"
  EOS
end
