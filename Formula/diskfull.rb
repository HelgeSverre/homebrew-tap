class Diskfull < Formula
  desc "Shows where your disk space went and what is safe to delete"
  homepage "https://github.com/HelgeSverre/diskfull"
  version "0.1.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/HelgeSverre/diskfull/releases/download/v0.1.1/diskfull-macos-arm64.tar.gz"
      sha256 "b43cdbe7d94c9a5a6f440eb8baa7ec26d804013007dc9fd650bb13f1cf1c9b14"
    end
    if Hardware::CPU.intel?
      url "https://github.com/HelgeSverre/diskfull/releases/download/v0.1.1/diskfull-macos-x86_64.tar.gz"
      sha256 "d8eac7d5439165db334cfa7878afb0edb0d53e4899fddb74c918acdf670e3bbc"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/HelgeSverre/diskfull/releases/download/v0.1.1/diskfull-linux-arm64.tar.gz"
      sha256 "2fcc99f57fb21ded384414132f013ebf76d34fc7b15f90fab633447af95ec872"
    end
    if Hardware::CPU.intel?
      url "https://github.com/HelgeSverre/diskfull/releases/download/v0.1.1/diskfull-linux-x86_64.tar.gz"
      sha256 "b820dc3fe60438f8bbaea40f82ef64a8d9a0ded9951e2f33de8dbda2d31eb95c"
    end
  end
  license "MIT"

  def install
    bin.install "diskfull"
  end

  test do
    assert_match "diskfull", shell_output("#{bin}/diskfull --version")
  end
end
