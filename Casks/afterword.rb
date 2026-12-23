cask "afterword" do
  version "6.0.3"
  sha256 "872d288eef2f6b4814de71008d9998beffd478f9b93f0e76d422a63e0d90ff7b"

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
