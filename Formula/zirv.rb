class Zirv < Formula
  desc "Dynamic CLI tool to streamline tasks and boost productivity"
  homepage "https://github.com/Glubiz/zirv-cli"
  license "MIT"
  version "4.79.0"

  if OS.mac?
    url "https://github.com/Glubiz/zirv-cli/releases/download/v4.79.0/zirv-4.79.0-macos.tar.gz"
    sha256 "9a50ad6d990f5ed39e9a0b6facdb914b97c70b7e48e8fec2d3f45c2e505de9e4"
  elsif OS.linux?
    url "https://github.com/Glubiz/zirv-cli/releases/download/v4.79.0/zirv-4.79.0-linux.tar.gz"
    sha256 "5d9a002509b847a0cd2b3b00327724cbf68cc06442939506300b0869d57fb11b"
  end

  def install
    bin.install "zirv"
  end

  test do
    system "#{bin}/zirv", "--version"
  end
end
