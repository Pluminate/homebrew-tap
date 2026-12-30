cask "pluminate" do
  arch arm: "arm64", intel: "x86_64"

  version "1.0.7"
  sha256 arm:   "aacd8373d1fc4184ac563a7fc45c3fc1135125a777bbe60d51e8ae984007cb6c",
         intel: "ea9b6e5bc7d0a8c96d7a53c523ea1a1f1a61f37ee010d8c9ce0e03d83e4a4102"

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
