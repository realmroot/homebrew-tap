class Realmroot < Formula
  desc "Agent-native CLI for Realmroot resources and authorization"
  homepage "https://github.com/realmroot/cli"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/realmroot/cli/releases/download/v0.7.1/realmroot_0.7.1_darwin_arm64.tar.gz"
      sha256 "823547863847cc220243bc8150e70d2903f4d70d976e32d033e17ddf70e08834"
    else
      url "https://github.com/realmroot/cli/releases/download/v0.7.1/realmroot_0.7.1_darwin_amd64.tar.gz"
      sha256 "23da82b387fe72fd2cd300a0ff9c56fd74bafa100a6728b4bbe64e64bc9328a8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/realmroot/cli/releases/download/v0.7.1/realmroot_0.7.1_linux_arm64.tar.gz"
      sha256 "37d099dd0ba87971079648012d665f6d97207174a7e4d8a2b6ca6d0edf353e55"
    else
      url "https://github.com/realmroot/cli/releases/download/v0.7.1/realmroot_0.7.1_linux_amd64.tar.gz"
      sha256 "48f5ac49bc11575a5c1001835184819297d0d59a6e073e25daef747737e14a27"
    end
  end

  def install
    bin.install "realmroot"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/realmroot version")
  end
end
