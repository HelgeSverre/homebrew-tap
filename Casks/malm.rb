cask "malm" do
  version "0.5.3"
  sha256 "f8e3a59f92cf4f9ae1f57f364e473c869895d07d33f53df4603a933eb81db784"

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
    Download Qwen4-35B-A3B (UD-IQ4_XS + vision, ~33 GB) before launching:
      brew install hf
      hf download unsloth/Qwen4-35B-A3B-GGUF \\
        --include "UD-IQ4_XS/*.gguf" --include "mmproj-F16.gguf" \\
        --local-dir "$HOME/Library/Application Support/Malm/models/Qwen4-35B-A3B"

    Then launch Malm.app from Applications (`open -a Malm`), or run headless:
      malm serve --port 7420
  EOS
end
