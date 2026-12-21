cask "imquisitor" do
  version "0.3.5"
  sha256 "54e4a24b201b485c5e5a40b0004bd6e00a6e5a33b2162cb222494cd6b00ea81b"

  url "https://github.com/ondrik/imquisitor/releases/download/v#{version}/IMquisitor-#{version}.zip"
  name "IMquisitor"
  desc "Switcher for web chat clients (Discord, Zulip, Google Chat, WhatsApp, ...)"
  homepage "https://github.com/ondrik/imquisitor"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "IMquisitor.app"

  # IMquisitor is ad-hoc signed but not notarized: without this, Gatekeeper
  # refuses to open the downloaded app.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/IMquisitor.app"]
  end

  zap trash: [
    "~/Library/Application Support/IMquisitor",
    "~/Library/Caches/io.github.ondrik.imquisitor",
    "~/Library/HTTPStorages/io.github.ondrik.imquisitor",
    "~/Library/Preferences/io.github.ondrik.imquisitor.plist",
    "~/Library/WebKit/io.github.ondrik.imquisitor",
  ]
end
