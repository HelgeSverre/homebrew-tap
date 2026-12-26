cask "borderline" do
  version "0.1.1"
  sha256 "19e463a4e8e2ec08d3f237a4a0bbaf33a91af36263a19a15dbc138b8fd806e8b"
  url "https://github.com/HelgeSverre/borderline/releases/download/v#{version}/Borderline-#{version}-universal.zip"
  name "Borderline"
  desc "Lightweight macOS menu bar utility for adding colored borders around windows"
  homepage "https://github.com/HelgeSverre/borderline"

  livecheck do
    url "https://github.com/HelgeSverre/borderline/releases"
    regex(/^v?(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  depends_on macos: :sonoma

  app "Borderline.app"

  uninstall quit: "com.borderline.app"

  zap trash: [
    "~/Library/Preferences/com.borderline.app.plist",
  ]
end
