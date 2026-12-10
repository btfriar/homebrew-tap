cask "ovi" do
  version "0.2.26"
  sha256 "2e900565dcaca08adc4fb3ad8c370c108a026b3377215fabf7bde0b7821db739"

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
