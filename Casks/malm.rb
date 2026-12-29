cask "malm" do
  version "0.4.0"
  sha256 "4953d185bc0591e1d1d6d52bab25d5dda9ba674d542db56cdfb113e21d0ba460"

  url "https://github.com/HelgeSverre/malm/releases/download/v#{version}/Malm-v#{version}-arm64.zip"
  name "Malm"
  desc "Apple Silicon Metal 3 inference engine and menubar chat app for Qwen4-35B-A3B"
  homepage "https://github.com/HelgeSverre/malm"

  livecheck do
    url "https://github.com/HelgeSverre/malm/releases"
    regex(/^v?(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  depends_on macos: :sequoia
  depends_on arch: :arm64

  app "Malm.app"
  binary "#{appdir}/Malm.app/Contents/MacOS/malm-engine", target: "malm"

  uninstall quit: "no.helgesverre.malm"

  zap trash: [
    "~/Library/Application Support/Malm",
    "~/Library/Caches/malm",
    "~/Library/Caches/no.helgesverre.malm",
    "~/Library/HTTPStorages/no.helgesverre.malm",
    "~/Library/Preferences/no.helgesverre.malm.plist",
    "~/Library/Saved Application State/no.helgesverre.malm.savedState",
  ]

  caveats <<~EOS
    Malm targets Qwen4-35B-A3B (UD-IQ4_XS split GGUF) on Apple Silicon.
    Open Malm.app from Applications, or run the local server from the CLI:
      malm serve --port 7420
  EOS
end
