cask "easycompare" do
  version "1.4.0"
  sha256 "3b232762993e73cecfc39dfdc8e03f902eeeeb9fbdd6caa6ce8f44cafc441c25"

  url "https://storage.googleapis.com/easycompare-media/mac/EasyCompare-#{version}.dmg"
  name "EasyCompare"
  desc "Compare up to 200 stocks and ETFs on one chart"
  homepage "https://easycompare.io/mac"

  livecheck do
    url "https://easycompare.io/mac/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sonoma

  app "EasyCompare.app"

  zap trash: [
    "~/Library/Application Support/EasyCompare",
    "~/Library/Caches/io.easycompare.mac",
    "~/Library/HTTPStorages/io.easycompare.mac",
    "~/Library/Preferences/io.easycompare.mac.plist",
    "~/Library/Saved Application State/io.easycompare.mac.savedState",
  ]
end
