class Glue < Formula
  desc "Terminal-native coding agent"
  homepage "https://getglue.dev"
  version "0.11.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/HelgeSverre/glue/releases/download/v0.11.0/glue-macos-arm64.tar.gz"
      sha256 "32533141bc1cd72c42822a892c255666cd19cab458b34af2b54f8404d5b9cdca"
    end
    on_intel do
      odie "glue does not ship Intel Mac binaries. Apple Silicon (arm64) only."
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/HelgeSverre/glue/releases/download/v0.11.0/glue-linux-x64.tar.gz"
      sha256 "01e7e18657fb82f0a8f5086add98b8ea75fef82f19ca4cf214e50cf9a2904b8e"
    end
    on_arm do
      url "https://github.com/HelgeSverre/glue/releases/download/v0.11.0/glue-linux-arm64.tar.gz"
      sha256 "e11aa3353a58f50952951ed4643ff66ebf9fcb37edda6b9f0a78789280023130"
    end
  end

  def install
    bin.install "glue"
  end

  test do
    assert_match(/\d+\.\d+\.\d+/, shell_output("#{bin}/glue --version"))
  end
end
