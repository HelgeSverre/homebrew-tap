class Diskfull < Formula
  desc "Shows where your disk space went and what is safe to delete"
  homepage "https://github.com/HelgeSverre/diskfull"
  version "0.1.8"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/HelgeSverre/diskfull/releases/download/v0.1.8/diskfull-macos-arm64.tar.gz"
      sha256 "36452367596fa5f52a7fa9642d20f8fa61a22713538590d61132db6b73568ae4"
    end
    if Hardware::CPU.intel?
      url "https://github.com/HelgeSverre/diskfull/releases/download/v0.1.8/diskfull-macos-x86_64.tar.gz"
      sha256 "07404629b82e47f25ccb7d9bd3246a8eae8c532d3a4cc0d0a233743ae5f7a77d"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/HelgeSverre/diskfull/releases/download/v0.1.8/diskfull-linux-arm64.tar.gz"
      sha256 "b14a8cbb7ee1506e141e2171ae24dd289ef923f3e6b98e03599120afa16eac0f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/HelgeSverre/diskfull/releases/download/v0.1.8/diskfull-linux-x86_64.tar.gz"
      sha256 "947ba1a4873c41c2ec35b49b12d20b7f84bf888d71b7e938ef730e3a8fcb232a"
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
