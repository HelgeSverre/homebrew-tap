class Diskfull < Formula
  desc "Shows where your disk space went and what is safe to delete"
  homepage "https://github.com/HelgeSverre/diskfull"
  version "0.1.6"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/HelgeSverre/diskfull/releases/download/v0.1.6/diskfull-macos-arm64.tar.gz"
      sha256 "0685013f887b20c7663786b0892176a7fd14ca38337dcb7fc825dd77350c49da"
    end
    if Hardware::CPU.intel?
      url "https://github.com/HelgeSverre/diskfull/releases/download/v0.1.6/diskfull-macos-x86_64.tar.gz"
      sha256 "0c1d8b53ae4ebaa6bb9a1e230c826922b5714e66536cc2377681bf9531978610"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/HelgeSverre/diskfull/releases/download/v0.1.6/diskfull-linux-arm64.tar.gz"
      sha256 "7ff2480e5c4a83d7abcf1bcacf5b0a6f6150ff030849c86fc911460ac93f6362"
    end
    if Hardware::CPU.intel?
      url "https://github.com/HelgeSverre/diskfull/releases/download/v0.1.6/diskfull-linux-x86_64.tar.gz"
      sha256 "513f7634ef67bcb31333428eea0bacbba9201dcc42ed7b02307eb86b750c35f6"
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
