cask "pluminate" do
  arch arm: "arm64", intel: "x86_64"

  version "1.0.8"
  sha256 arm:   "d3ffc2ad1ad9ae44c2510cd6b0d1a2338cac01cc5e112b63e66f467e14154edb",
         intel: "6b8370d54ef4d72f08b6db09dfa3dadc93c1ae87b8d06b6e6045b9d71a269f0f"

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
