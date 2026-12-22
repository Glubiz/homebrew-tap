class Zirv < Formula
  desc "Dynamic CLI tool to streamline tasks and boost productivity"
  homepage "https://github.com/Glubiz/zirv-cli"
  license "MIT"
  version "4.82.0"

  if OS.mac?
    url "https://github.com/Glubiz/zirv-cli/releases/download/v4.82.0/zirv-4.82.0-macos.tar.gz"
    sha256 "a150dd8b8e48cfc8e7e6c668e328429cf37eed83189ee5148a6912c1c3cc2829"
  elsif OS.linux?
    url "https://github.com/Glubiz/zirv-cli/releases/download/v4.82.0/zirv-4.82.0-linux.tar.gz"
    sha256 "41896d8b374960d0c464a11df75faf472fc892c7fb488cd36c2e5d3aced73221"
  end

  def install
    bin.install "zirv"
  end

  test do
    system "#{bin}/zirv", "--version"
  end
end
