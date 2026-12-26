cask "borderline" do
  version "0.1.0"
  sha256 "25edb599f76a4a64385a4e7a62de6153bdefbc06ac24d754846dde2a19828617"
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
