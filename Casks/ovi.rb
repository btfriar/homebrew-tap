cask "ovi" do
  version "0.2.25"
  sha256 "484a5a9711ba84fe3db7e34a494d7812fd92ec4e679b6b419fcf9792a65d7df9"

  url "https://ovi.friar.dev/releases/Ovi-#{version}.dmg"
  name "Ovi"
  desc "Editor for reviewing changes made by coding agents"
  homepage "https://ovi.friar.dev/"

  livecheck do
    url "https://ovi.friar.dev/update.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Ovi.app"
  binary "#{appdir}/Ovi.app/Contents/Resources/bin/ovi"

  zap trash: [
    "~/Library/Application Support/Ovi",
    "~/Library/Logs/Ovi",
  ]
end
