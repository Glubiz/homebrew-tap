class Zirv < Formula
  desc "Dynamic CLI tool to streamline tasks and boost productivity"
  homepage "https://github.com/Glubiz/zirv-cli"
  license "MIT"
  version "4.87.0"

  if OS.mac?
    url "https://github.com/Glubiz/zirv-cli/releases/download/v4.87.0/zirv-4.87.0-macos.tar.gz"
    sha256 "c25ea49a19783ca0c1228818dca432a46626dbb869fe1ef312b36f7fc72244cb"
  elsif OS.linux?
    url "https://github.com/Glubiz/zirv-cli/releases/download/v4.87.0/zirv-4.87.0-linux.tar.gz"
    sha256 "d42d296b59a016b4b52f92eae381668a683464fc04410b235c67330699ceb36b"
  end

  def install
    bin.install "zirv"
  end

  test do
    system "#{bin}/zirv", "--version"
  end
end
