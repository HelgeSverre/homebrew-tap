class Diskfull < Formula
  desc "Shows where your disk space went and what is safe to delete"
  homepage "https://github.com/HelgeSverre/diskfull"
  version "0.1.7"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/HelgeSverre/diskfull/releases/download/v0.1.7/diskfull-macos-arm64.tar.gz"
      sha256 "7d1f99e6fc2ddbd9a0ed78e745f51d9cac96830d10a67a8ca6a6b6b4376a56a2"
    end
    if Hardware::CPU.intel?
      url "https://github.com/HelgeSverre/diskfull/releases/download/v0.1.7/diskfull-macos-x86_64.tar.gz"
      sha256 "153dcd0b3d8f1bbfee9580eabca62b449ebbdd8748e5fe4f67e7372a3bafad3d"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/HelgeSverre/diskfull/releases/download/v0.1.7/diskfull-linux-arm64.tar.gz"
      sha256 "0f5e3f635ddc19458dd947df11bd4c3bdaf2f7cd9bc618d4516e5d3a9748a486"
    end
    if Hardware::CPU.intel?
      url "https://github.com/HelgeSverre/diskfull/releases/download/v0.1.7/diskfull-linux-x86_64.tar.gz"
      sha256 "ec5f4e164c44cdbed1c6a701198d8a4a41d5501091741f139d88053af91b49fd"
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
