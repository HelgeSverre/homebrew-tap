cask "malm" do
  version "0.5.0"
  sha256 "d297bed2a0b135e08a470f8a3e6de6a09b6ffafff02891f66f7a9c19991b9b23"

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
