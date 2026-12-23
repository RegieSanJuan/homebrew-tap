cask "frameshift" do
  version "0.1.1,10"
  sha256 "2bccecf59791d1a2082d9fe80979dcae457a46fb37f45fda52692fe373d3c86e"

  url "https://github.com/RegieSanJuan/frameshift-releases/releases/download/v#{version.csv.first}/FrameShift-#{version.csv.first}-#{version.csv.second}.dmg"
  name "FrameShift"
  desc "Virtual camera with gesture effects for any app that uses a camera"
  homepage "https://frameshift-inky.vercel.app/"

  livecheck do
    url "https://github.com/RegieSanJuan/frameshift-releases/releases/latest/download/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "FrameShift.app"

  uninstall quit: "dev.frameshift.app"

  zap trash: [
    "~/Library/Application Scripts/dev.frameshift.app",
    "~/Library/Application Scripts/XMSBD32Z8Q.dev.frameshift.app",
    "~/Library/Caches/dev.frameshift.app",
    "~/Library/Containers/dev.frameshift.app",
    "~/Library/Group Containers/XMSBD32Z8Q.dev.frameshift.app",
  ]

  caveats <<~EOS
    Homebrew does not remove the camera extension that FrameShift adds to macOS.
    Before you uninstall, open FrameShift and select Settings > Camera > Remove…
  EOS
end
