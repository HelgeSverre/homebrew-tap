class Diskfull < Formula
  desc "Shows where your disk space went and what is safe to delete"
  homepage "https://github.com/HelgeSverre/diskfull"
  version "0.1.4"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/HelgeSverre/diskfull/releases/download/v0.1.4/diskfull-macos-arm64.tar.gz"
      sha256 "7be0ea3c4c434039b690a95386927cca6082bf5da86f9a701a9a6b05443451f2"
    end
    if Hardware::CPU.intel?
      url "https://github.com/HelgeSverre/diskfull/releases/download/v0.1.4/diskfull-macos-x86_64.tar.gz"
      sha256 "7978ec0b80c3230705ac3077c6a5697e228368237616ab3d6616bf8a5c8433fa"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/HelgeSverre/diskfull/releases/download/v0.1.4/diskfull-linux-arm64.tar.gz"
      sha256 "0e30b52abd55bfbe93039b4b492984b34b88d8fba61c7a21124e36ca31e8a6d8"
    end
    if Hardware::CPU.intel?
      url "https://github.com/HelgeSverre/diskfull/releases/download/v0.1.4/diskfull-linux-x86_64.tar.gz"
      sha256 "af8eb224833414e7c9cf13a47ab521f9960d31e8334b7aeee4b2c24195a249c9"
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
