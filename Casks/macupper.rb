cask "macupper" do
  version "1.0.0b19"
  sha256 "97e1ac6865e926a313c118a789cf6ad4b89c7d21bd0bcac532c70efd2d080466"

  url "https://macupper.app/downloads/MacUpper-#{version}.dmg"
  name "MacUpper"
  desc "Finds and installs updates for apps and audio plug-ins"
  homepage "https://macupper.app/"

  livecheck do
    url "https://macupper.app/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :ventura

  app "MacUpper.app"

  uninstall launchctl: [
              "app.macupper.agent",
              "app.macupper.login",
              "app.macupper.menubar",
            ],
            quit:      "app.macupper.MacUpper"

  zap trash: [
    "~/Library/Application Support/MacUpper",
    "~/Library/Caches/MacUpper",
    "~/Library/HTTPStorages/app.macupper.MacUpper",
    "~/Library/Preferences/app.macupper.MacUpper.plist",
    "~/Library/Saved Application State/app.macupper.MacUpper.savedState",
    "~/Library/WebKit/app.macupper.MacUpper",
  ]
end
