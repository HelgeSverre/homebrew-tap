class Diskfull < Formula
  desc "Shows where your disk space went and what is safe to delete"
  homepage "https://github.com/HelgeSverre/diskfull"
  version "0.1.2"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/HelgeSverre/diskfull/releases/download/v0.1.2/diskfull-macos-arm64.tar.gz"
      sha256 "541687535d8cea43e49279e249052d2c82560e3b7e4401e4fc14e42e87bfd6aa"
    end
    if Hardware::CPU.intel?
      url "https://github.com/HelgeSverre/diskfull/releases/download/v0.1.2/diskfull-macos-x86_64.tar.gz"
      sha256 "877218895ba93077a81239359fc1ee4ae8453422c8914f24fbb2c4f0e4317e52"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/HelgeSverre/diskfull/releases/download/v0.1.2/diskfull-linux-arm64.tar.gz"
      sha256 "e2d3229b229eb7549bb1503da267d6a2ac3047b96ba9a35ab865c49f727e0eab"
    end
    if Hardware::CPU.intel?
      url "https://github.com/HelgeSverre/diskfull/releases/download/v0.1.2/diskfull-linux-x86_64.tar.gz"
      sha256 "50fc0e381327ff8da8dfa49270e3e82ee07c448a60e6666af1a0e8e8ee6a65a8"
    end
  end
  license "MIT"

  def install
    bin.install "diskfull"
    generate_completions_from_executable(bin/"diskfull", "--completions", shells: [:bash, :zsh, :fish])
  end

  test do
    assert_match "diskfull", shell_output("#{bin}/diskfull --version")
  end
end
