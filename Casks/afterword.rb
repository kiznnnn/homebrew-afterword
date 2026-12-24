cask "afterword" do
  version "6.0.4"
  sha256 "8c0a38f48a3cfa41a724a4cee3a040fea7011b7203a38deda09540364e62d5f2"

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
