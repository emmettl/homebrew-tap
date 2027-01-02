cask "roomcad" do
  version "0.2.0"
  sha256 "59e3c8e6ecac73681bb01483e31e458728e0848ad93c01323d81b2d6e42e6717"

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
