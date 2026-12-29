# Rendered by .github/workflows/publish-packages.yml on each release and
# pushed to the hegsie/homebrew-gitnado tap as Casks/gitnado.rb.
cask "gitnado" do
  version "1.4.0"
  sha256 "c0b4454d4f7f8ea2e022cfedd84466b3bb40f923038de084bd797a6354e892d3"

  url "https://github.com/hegsie/gitnado/releases/download/v#{version}/Gitnado_#{version}_aarch64.dmg"
  name "Gitnado"
  desc "Fast, privacy-first Git GUI client"
  homepage "https://gitnado.dev"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :big_sur"

  app "Gitnado.app"

  zap trash: [
    "~/Library/Application Support/io.github.hegsie.gitnado",
    "~/Library/Caches/io.github.hegsie.gitnado",
    "~/Library/Preferences/io.github.hegsie.gitnado.plist",
    "~/Library/Saved Application State/io.github.hegsie.gitnado.savedState",
    "~/Library/WebKit/io.github.hegsie.gitnado",
  ]
end
