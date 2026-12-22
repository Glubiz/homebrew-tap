class Zirv < Formula
  desc "Dynamic CLI tool to streamline tasks and boost productivity"
  homepage "https://github.com/Glubiz/zirv-cli"
  license "MIT"
  version "4.81.0"

  if OS.mac?
    url "https://github.com/Glubiz/zirv-cli/releases/download/v4.81.0/zirv-4.81.0-macos.tar.gz"
    sha256 "7dd9fcf55af07e129e3c62fe957b133bca8c288673f2974b754c048f2afddf83"
  elsif OS.linux?
    url "https://github.com/Glubiz/zirv-cli/releases/download/v4.81.0/zirv-4.81.0-linux.tar.gz"
    sha256 "c05db7cb08b5774434c0f7c2262ff47b2122a7dda7f81fa6ccb4f209a402368f"
  end

  def install
    bin.install "zirv"
  end

  test do
    system "#{bin}/zirv", "--version"
  end
end
