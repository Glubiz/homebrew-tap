class Zirv < Formula
  desc "Dynamic CLI tool to streamline tasks and boost productivity"
  homepage "https://github.com/Glubiz/zirv-cli"
  license "MIT"
  version "4.84.0"

  if OS.mac?
    url "https://github.com/Glubiz/zirv-cli/releases/download/v4.84.0/zirv-4.84.0-macos.tar.gz"
    sha256 "c3f4176a7360ede6ce51fc91b0ef8aa0f7a2c6e50e09b51df91be16c3020c633"
  elsif OS.linux?
    url "https://github.com/Glubiz/zirv-cli/releases/download/v4.84.0/zirv-4.84.0-linux.tar.gz"
    sha256 "16320709c2e5a063088f28a97dc3b076e8dc72f7cb0dc843daf269dffecb0f18"
  end

  def install
    bin.install "zirv"
  end

  test do
    system "#{bin}/zirv", "--version"
  end
end
