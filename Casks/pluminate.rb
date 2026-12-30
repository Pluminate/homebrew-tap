cask "pluminate" do
  arch arm: "arm64", intel: "x86_64"

  version "1.0.12"
  sha256 arm:   "f8d350f9d4f23322210650522cc81cd81f824da37aa3eda76a4eb734ac11a03a",
         intel: "d968191014a6544e94a31c12a86679db5c361b145111dc34ea019944ecfa8cf8"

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
