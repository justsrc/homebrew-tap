cask "mark-text" do
  arch arm: "arm64", intel: "x64"

  version "0.24.0"
  sha256 arm:   "726631145cf2255be9ae2e4fbe06ac81181bf44da8425e73da59c9c12469a5cf",
         intel: "05acf2e446fb67af67df926fa2aca98b4d68404a94e92927ba9857aa15c8d970"

  url "https://github.com/marktext/marktext/releases/download/v#{version}/marktext-mac-#{arch}-#{version}.dmg"
  name "MarkText"
  desc "Markdown editor"
  homepage "https://github.com/marktext/marktext"

  auto_updates true
  depends_on macos: :ventura

  app "MarkText.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-rd", "com.apple.quarantine", "{{appdir}}/MarkText.app"],
        must_succeed: false
  end

  zap trash: [
    "~/Library/Application Support/marktext",
    "~/Library/Logs/marktext",
    "~/Library/Preferences/com.github.marktext.marktext.plist",
    "~/Library/Saved Application State/com.github.marktext.marktext.savedState",
  ]
end
