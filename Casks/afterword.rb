cask "afterword" do
  version "6.0.1"
  sha256 "0606422009fdb605097d6a1eaee45ef907cff36b9e48f403df3e1207fd6e0b04"

  url "https://getafterword.me/download/Afterword-#{version}.dmg"
  name "Afterword"
  desc "Offline Mac meeting and lecture notes with zero bots and plain Markdown"
  homepage "https://getafterword.me/"

  livecheck do
    url "https://getafterword.me/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on arch: :arm64

  app "Afterword.app"

  caveats <<~EOS
    Afterword is distributed directly outside the Mac App Store (so system audio
    capture and updates stay fast with no App Store limits). On first launch,
    open System Settings -> Privacy & Security and click "Open Anyway" once.
    Future updates install automatically via Sparkle.
  EOS
end
