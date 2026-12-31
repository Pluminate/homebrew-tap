cask "pluminate" do
  arch arm: "arm64", intel: "x86_64"

  version "1.0.13"
  sha256 arm:   "bb5e6226e77bf370c6b832d774a21ea5728e98cfd07895b83ad424305bf61e1a",
         intel: "b3a314cd9d9a738fe8462702f3d82c311692f18ead91331c12cddc0e06a5f930"

  url "https://github.com/Pluminate/pluminate-ide/releases/download/v#{version}/Pluminate-#{arch}.dmg"
  name "Pluminate"
  desc "Native IDE for Android, Kotlin and backend projects"
  homepage "https://pluminate.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Pluminate.app"

  zap trash: [
    "~/Library/Application Support/Pluminate",
    "~/Library/Caches/Pluminate",
    "~/Library/Preferences/com.pluminate.app.plist",
    "~/Library/Preferences/com.pluminate.Pluminate.plist",
  ]
end
