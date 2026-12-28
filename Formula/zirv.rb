class Zirv < Formula
  desc "Dynamic CLI tool to streamline tasks and boost productivity"
  homepage "https://github.com/Glubiz/zirv-cli"
  license "MIT"
  version "4.86.0"

  if OS.mac?
    url "https://github.com/Glubiz/zirv-cli/releases/download/v4.86.0/zirv-4.86.0-macos.tar.gz"
    sha256 "5295ec0cf8411fed72250a158826f4a420b5405777bc3eea6f32e54b9bdfbbbc"
  elsif OS.linux?
    url "https://github.com/Glubiz/zirv-cli/releases/download/v4.86.0/zirv-4.86.0-linux.tar.gz"
    sha256 "237b0ac5af31225039f7d69ced6c3ecf6de351038392297eed6d5e220d2e5d19"
  end

  def install
    bin.install "zirv"
  end

  test do
    system "#{bin}/zirv", "--version"
  end
end
