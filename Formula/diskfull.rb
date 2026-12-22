class Diskfull < Formula
  desc "Shows where your disk space went and what is safe to delete"
  homepage "https://github.com/HelgeSverre/diskfull"
  version "0.1.5"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/HelgeSverre/diskfull/releases/download/v0.1.5/diskfull-macos-arm64.tar.gz"
      sha256 "2dd377b87b81f386e0ff54706c22c762c20cb274f2efb17a2dba54a85f424077"
    end
    if Hardware::CPU.intel?
      url "https://github.com/HelgeSverre/diskfull/releases/download/v0.1.5/diskfull-macos-x86_64.tar.gz"
      sha256 "8b51ad63c708055d790ddbae12748bc1c43a72c220d54dc15b8a48c77703cb83"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/HelgeSverre/diskfull/releases/download/v0.1.5/diskfull-linux-arm64.tar.gz"
      sha256 "c43481697038659e5b5a8bf0a5fe2c4ba83459e136754240053e0449e1d804bb"
    end
    if Hardware::CPU.intel?
      url "https://github.com/HelgeSverre/diskfull/releases/download/v0.1.5/diskfull-linux-x86_64.tar.gz"
      sha256 "4a5d82e24cc49e7e572a451998189258a7366ee2943ac61f38f7e783ee5a4bd6"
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
