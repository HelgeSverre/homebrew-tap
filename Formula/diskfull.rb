class Diskfull < Formula
  desc "Shows where your disk space went and what is safe to delete"
  homepage "https://github.com/HelgeSverre/diskfull"
  version "0.1.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/HelgeSverre/diskfull/releases/download/v0.1.0/diskfull-macos-arm64.tar.gz"
      sha256 "41472b4708c71f1fffeb868e5bde43d855dab40fda9e464024258a9273cad836"
    end
    if Hardware::CPU.intel?
      url "https://github.com/HelgeSverre/diskfull/releases/download/v0.1.0/diskfull-macos-x86_64.tar.gz"
      sha256 "47a1be53e402ed7c68201a3cb17d8732926dbf2a51c4a688dd31621605556ffd"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/HelgeSverre/diskfull/releases/download/v0.1.0/diskfull-linux-arm64.tar.gz"
      sha256 "31c061a932eabfa817748deeadc537dc0d506b0c1bc74538a951261476687bf9"
    end
    if Hardware::CPU.intel?
      url "https://github.com/HelgeSverre/diskfull/releases/download/v0.1.0/diskfull-linux-x86_64.tar.gz"
      sha256 "1be49637937982e737b76a3e577e9e655122e8355c77894173b62968d35542c4"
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
