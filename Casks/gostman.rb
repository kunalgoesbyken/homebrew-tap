cask "gostman" do
  version "1.28.0"
  sha256 "cf8b543614dcb7e84f5498a74af84117cb379a4ed4fa503b4ac42dcade967e31"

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
