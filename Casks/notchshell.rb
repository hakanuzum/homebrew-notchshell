cask "notchshell" do
  version "0.7.0"
  sha256 "b49c0341de2fcd43824dc0c9dd7b83677454ae03c59ca1f57211e595ecec991d"

  url "https://github.com/hakanuzum/notchshell/releases/download/v#{version}/Notchshell-#{version}.dmg",
      verified: "github.com/hakanuzum/notchshell/"
  name "Notchshell"
  desc "One hotkey — the terminal is already open"
  homepage "https://github.com/hakanuzum/notchshell"

  livecheck do
    url :url
    strategy :github_latest
  end

  # Sparkle updates the app in place; leave `brew upgrade` out of that fight.
  auto_updates true
  depends_on macos: :sonoma
  depends_on arch: :arm64

  app "Notchshell.app"
  binary "#{appdir}/Notchshell.app/Contents/MacOS/notchshell-cli", target: "notchshell"

  # The app is ad-hoc signed, not notarised, so Gatekeeper refuses to launch it
  # while the download carries a quarantine flag. Homebrew applies that flag
  # unconditionally (there is no `--no-quarantine` any more), so strip it here.
  # Remove this block once the app ships with a Developer ID and a stapled ticket.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Notchshell.app"]
  end

  uninstall quit: "com.notchshell.app"

  zap trash: [
    "/usr/local/bin/notchshell",
    "~/.config/notchshell",
    "~/.local/bin/notchshell",
    "~/.local/share/notchshell",
    "~/Library/Application Scripts/com.notchshell.app.finder",
    "~/Library/Caches/com.notchshell.app",
    "~/Library/Containers/com.notchshell.app.finder",
    "~/Library/HTTPStorages/com.notchshell.app",
    "~/Library/HTTPStorages/com.notchshell.app.binarycookies",
    "~/Library/Preferences/com.notchshell.app.plist",
    "~/Library/Saved Application State/com.notchshell.app.savedState",
  ]
end
