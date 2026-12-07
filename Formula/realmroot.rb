class Realmroot < Formula
  desc "Agent-native CLI for Realmroot resources and authorization"
  homepage "https://github.com/realmroot/cli"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/realmroot/cli/releases/download/v0.6.2/realmroot_0.6.2_darwin_arm64.tar.gz"
      sha256 "337fcb4974e718a4554c19ff36db572b70c2e409c169f9daefcd625b1074e72f"
    else
      url "https://github.com/realmroot/cli/releases/download/v0.6.2/realmroot_0.6.2_darwin_amd64.tar.gz"
      sha256 "7512a788714e9775f6b7fcc892edd77e3e5cd4e0073e95a24c8da65c2ee1f1c1"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/realmroot/cli/releases/download/v0.6.2/realmroot_0.6.2_linux_arm64.tar.gz"
      sha256 "78cf0d5843e650751d960616f6351c2644a6ce35243ff49a0accb23094d6317a"
    else
      url "https://github.com/realmroot/cli/releases/download/v0.6.2/realmroot_0.6.2_linux_amd64.tar.gz"
      sha256 "50ef0ee884b27f4b893cc226ad5e53e1562b450f88efd1211882585657dc9944"
    end
  end

  def install
    bin.install "realmroot"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/realmroot version")
  end
end
