cask "pluminate" do
  arch arm: "arm64", intel: "x86_64"

  version "1.0.6"
  sha256 arm:   "820c04eabe174316d9e00e020dd7228c5aac9f64b6a3152bbb5d24c7e6a122d6",
         intel: "334d4fda4719c2a8741e34242663a2d54ea082edbad481db0447094993bbdf45"

  url "https://github.com/Pluminate/pluminate-ide/releases/download/v#{version}/Pluminate-#{arch}.dmg",
      verified: "github.com/Pluminate/pluminate-ide/"
  name "Pluminate"
  desc "Native IDE for Android, Kotlin and backend projects"
  homepage "https://pluminate.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :tahoe

  app "Pluminate.app"

  zap trash: [
    "~/Library/Application Support/Pluminate",
    "~/Library/Caches/Pluminate",
    "~/Library/Preferences/com.pluminate.app.plist",
    "~/Library/Preferences/com.pluminate.Pluminate.plist",
  ]
end
