class Zirv < Formula
  desc "Dynamic CLI tool to streamline tasks and boost productivity"
  homepage "https://github.com/Glubiz/zirv-cli"
  license "MIT"
  version "4.83.0"

  if OS.mac?
    url "https://github.com/Glubiz/zirv-cli/releases/download/v4.83.0/zirv-4.83.0-macos.tar.gz"
    sha256 "c6a44d338ab8eeb7115890c2881e0cfee5afd27af31114e9b8b6a85df1f1b9a2"
  elsif OS.linux?
    url "https://github.com/Glubiz/zirv-cli/releases/download/v4.83.0/zirv-4.83.0-linux.tar.gz"
    sha256 "3ee600ca453c9a2f6693184714a9a3564a4b124727f30fb01b0ddba68cc10b77"
  end

  def install
    bin.install "zirv"
  end

  test do
    system "#{bin}/zirv", "--version"
  end
end
