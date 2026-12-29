class Glue < Formula
  desc "Terminal-native coding agent"
  homepage "https://getglue.dev"
  version "0.12.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/HelgeSverre/glue/releases/download/v0.12.0/glue-macos-arm64.tar.gz"
      sha256 "4d6b69f8a71765d7da02e9bba340122d780e6fddb75b714df76e7a4d47a513bb"
    end
    on_intel do
      odie "glue does not ship Intel Mac binaries. Apple Silicon (arm64) only."
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/HelgeSverre/glue/releases/download/v0.12.0/glue-linux-x64.tar.gz"
      sha256 "620f5429a4283caf9ff5e23a3ea6e139828e87e7ba168e8845482a0f6eb80a92"
    end
    on_arm do
      url "https://github.com/HelgeSverre/glue/releases/download/v0.12.0/glue-linux-arm64.tar.gz"
      sha256 "036e5fd672cf6e4b0bfcce8c14459a2c91e7ab325f1ecf4abfdb5e7b4f09264c"
    end
  end

  def install
    bin.install "glue"
  end

  test do
    assert_match(/\d+\.\d+\.\d+/, shell_output("#{bin}/glue --version"))
  end
end
