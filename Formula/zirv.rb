class Zirv < Formula
  desc "Dynamic CLI tool to streamline tasks and boost productivity"
  homepage "https://github.com/Glubiz/zirv-cli"
  license "MIT"
  version "4.80.1"

  if OS.mac?
    url "https://github.com/Glubiz/zirv-cli/releases/download/v4.80.1/zirv-4.80.1-macos.tar.gz"
    sha256 "d7842eaedd16171717b2589ca5110c8f0698afd98ff031c1ce4e37f4b9e07d4c"
  elsif OS.linux?
    url "https://github.com/Glubiz/zirv-cli/releases/download/v4.80.1/zirv-4.80.1-linux.tar.gz"
    sha256 "62dad1c4f5b9e36963d693877ed582afa436e758f859d9c9b40462ea748b1da3"
  end

  def install
    bin.install "zirv"
  end

  test do
    system "#{bin}/zirv", "--version"
  end
end
