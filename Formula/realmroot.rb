class Realmroot < Formula
  desc "Agent-native CLI for Realmroot resources and authorization"
  homepage "https://github.com/realmroot/cli"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/realmroot/cli/releases/download/v0.7.4/realmroot_0.7.4_darwin_arm64.tar.gz"
      sha256 "55951f29e38a08391a937f49db414506a6a82360b4c9e3edebeeb24c47d02155"
    else
      url "https://github.com/realmroot/cli/releases/download/v0.7.4/realmroot_0.7.4_darwin_amd64.tar.gz"
      sha256 "e5f0dbac55db802b26c43b49d0c35611d751170ca3edc5dd0a92428ab9a725dc"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/realmroot/cli/releases/download/v0.7.4/realmroot_0.7.4_linux_arm64.tar.gz"
      sha256 "444d6ccc4ae4dc07d245cc09da022e3f261744b621d3bca2707854106b154f05"
    else
      url "https://github.com/realmroot/cli/releases/download/v0.7.4/realmroot_0.7.4_linux_amd64.tar.gz"
      sha256 "eb62943a8b8c8bc0290ca9d7fc03f338ea225bad807743e0b3f6b86506200c88"
    end
  end

  def install
    bin.install "realmroot"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/realmroot version")
  end
end
