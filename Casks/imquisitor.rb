cask "imquisitor" do
  version "0.2.7"
  sha256 "7480e582c7a73c297c4b54c0dd29d54628c8740c9fe5a0f43c46ad7e04995ff1"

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
