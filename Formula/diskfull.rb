class Diskfull < Formula
  desc "Shows where your disk space went and what is safe to delete"
  homepage "https://github.com/HelgeSverre/diskfull"
  version "0.1.3"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/HelgeSverre/diskfull/releases/download/v0.1.3/diskfull-macos-arm64.tar.gz"
      sha256 "2ae6282f66b9cbb3b5a3181064e00c9da15913287cd48c5810c0a81c60672b3d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/HelgeSverre/diskfull/releases/download/v0.1.3/diskfull-macos-x86_64.tar.gz"
      sha256 "e9db019752752872c5c50f91b55bda2ebd3dc8e121ac20d7c44ef6b8435b7b85"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/HelgeSverre/diskfull/releases/download/v0.1.3/diskfull-linux-arm64.tar.gz"
      sha256 "2a312ccead88b631c9016f8cbdcc9cd0dd6004e3d0aa6117b4f14c3eb7a89f77"
    end
    if Hardware::CPU.intel?
      url "https://github.com/HelgeSverre/diskfull/releases/download/v0.1.3/diskfull-linux-x86_64.tar.gz"
      sha256 "2f64f272655054d6bc9241a206f5f0af94dea05f6125dcc416509fe77b971cc1"
    end
  end
  license "MIT"

  def install
    bin.install "diskfull"
    generate_completions_from_executable(bin/"diskfull", "--completions")
  end

  test do
    assert_match "diskfull", shell_output("#{bin}/diskfull --version")
  end
end
