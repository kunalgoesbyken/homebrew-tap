cask "gostman" do
  version "1.34.1"
  sha256 "d85dfc714121cbebe248539778f8e0823e66f09ef2e97a8928b4497a5042eccd"

  url "https://github.com/kunalgoesbyken/gostman/releases/download/v#{version}/Gostman-darwin-universal.dmg"
  name "Gostman"
  desc "API client for REST, GraphQL, gRPC and WebSocket. No account"
  homepage "https://github.com/kunalgoesbyken/gostman"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "Gostman.app"

  # The build is ad-hoc signed and not notarized, so on first launch macOS
  # would send the user to System Settings > Privacy & Security > Open Anyway.
  # Clearing the quarantine flag at install time avoids that. This is fine in
  # a personal tap; the official homebrew-cask repository would require a
  # notarized build instead.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Gostman.app"],
                   sudo: false
  end

  zap trash: [
    "~/.local/share/Gostman",
    "~/Library/Caches/app.gostman.desktop",
    "~/Library/HTTPStorages/app.gostman.desktop",
    "~/Library/Preferences/app.gostman.desktop.plist",
    "~/Library/Saved Application State/app.gostman.desktop.savedState",
    "~/Library/WebKit/app.gostman.desktop",
  ]
end
