cask "imquisitor" do
  version "0.2.6"
  sha256 "51738b9486a9e513ea7ead69566a7a3990ba6a01d7a9211e855e579b13b89b7f"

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
