class Zirv < Formula
  desc "Dynamic CLI tool to streamline tasks and boost productivity"
  homepage "https://github.com/Glubiz/zirv-cli"
  license "MIT"
  version "4.80.2"

  if OS.mac?
    url "https://github.com/Glubiz/zirv-cli/releases/download/v4.80.2/zirv-4.80.2-macos.tar.gz"
    sha256 "c80a01c1b90fde827f239b571bed8d294af4186cecc3d926422d28d82e130dcd"
  elsif OS.linux?
    url "https://github.com/Glubiz/zirv-cli/releases/download/v4.80.2/zirv-4.80.2-linux.tar.gz"
    sha256 "9d001f5ea068991128762ccbb03dc86545d609c94197976ef77cb7526a4613d4"
  end

  def install
    bin.install "zirv"
  end

  test do
    system "#{bin}/zirv", "--version"
  end
end
