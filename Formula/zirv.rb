class Zirv < Formula
  desc "Dynamic CLI tool to streamline tasks and boost productivity"
  homepage "https://github.com/Glubiz/zirv-cli"
  license "MIT"
  version "4.80.0"

  if OS.mac?
    url "https://github.com/Glubiz/zirv-cli/releases/download/v4.80.0/zirv-4.80.0-macos.tar.gz"
    sha256 "e2ce3f985e151e21f0841946f87bc80daa9427736d44ccafa81ed0012fa021b5"
  elsif OS.linux?
    url "https://github.com/Glubiz/zirv-cli/releases/download/v4.80.0/zirv-4.80.0-linux.tar.gz"
    sha256 "3407a3bd4f8d01e18ea1c45b4820981971fa8aea6b9af02480b6b3be1544bb80"
  end

  def install
    bin.install "zirv"
  end

  test do
    system "#{bin}/zirv", "--version"
  end
end
