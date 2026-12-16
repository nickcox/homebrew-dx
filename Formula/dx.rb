class Dx < Formula
  desc "Directory navigation CLI/TUI"
  homepage "https://github.com/nickcox/dx"
  version "0.14.0"
  license "MIT"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/nickcox/dx/releases/download/v0.14.0/dx-macos-arm64"
      sha256 "3fcaf8e44ef2460a1efaf95f449cb9309d27e5b4f8a9300a270a513e7d66ae1f"
    else
      url "https://github.com/nickcox/dx/releases/download/v0.14.0/dx-macos-x86_64"
      sha256 "a6ccb0a5027c9a197179f9aca28c6b0a09decf0852d5f86869731bf52e8acbd6"
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/nickcox/dx/releases/download/v0.14.0/dx-linux-arm64"
      sha256 "82fc275de42c5a3abfda6c0e068fb252d75a195ea66d3aafad6089f0a2a1709f"
    else
      url "https://github.com/nickcox/dx/releases/download/v0.14.0/dx-linux-x86_64"
      sha256 "8f72e2b07e760a21b5faee949257b8dae92f2814cb84c11601951b4c82feb659"
    end
  end
  def install
    bin.install Dir["dx-*"].first => "dx"
  end
  test do
    assert_match "Usage:", shell_output("#{bin}/dx --help")
  end
end
