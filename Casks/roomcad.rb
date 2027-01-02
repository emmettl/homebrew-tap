cask "roomcad" do
  version "0.3.0"
  sha256 "6d923bc341c217ce0158b245be4d22ffc8554b4b849373a2920d259ab64338ee"

  url "https://github.com/emmettl/RoomCAD/releases/download/v#{version}/RoomCAD-#{version}-macos-arm64.zip"
  name "RoomCAD"
  desc "Room acoustics modelling and impulse response generation"
  homepage "https://github.com/emmettl/RoomCAD"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "RoomCAD.app"

  zap trash: [
    "~/Library/Caches/RoomCAD",
    "~/Library/Preferences/dev.roomcad.RoomCAD.plist",
  ]
end
