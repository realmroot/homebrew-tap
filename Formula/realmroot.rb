class Realmroot < Formula
  desc "Agent-native CLI for Realmroot resources and authorization"
  homepage "https://github.com/realmroot/cli"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/realmroot/cli/releases/download/v0.6.0/realmroot_0.6.0_darwin_arm64.tar.gz"
      sha256 "44fe848a6f1d19f672c9dbfa17ac7253ccb088193beec7e1eb1db77a7535f963"
    else
      url "https://github.com/realmroot/cli/releases/download/v0.6.0/realmroot_0.6.0_darwin_amd64.tar.gz"
      sha256 "8365aaca477f63ee195b5f742a25a88ec310704ffd226126c445293fa5bcff14"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/realmroot/cli/releases/download/v0.6.0/realmroot_0.6.0_linux_arm64.tar.gz"
      sha256 "5b1f4f94a752ceccbbfb4dc9ca03e2e21d7213e3551f7a5cd11859e176999018"
    else
      url "https://github.com/realmroot/cli/releases/download/v0.6.0/realmroot_0.6.0_linux_amd64.tar.gz"
      sha256 "7d36fa4d9805fb5af801b99fd23ccae67652cc4005da114164a1a77063f8232d"
    end
  end

  def install
    bin.install "realmroot"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/realmroot version")
  end
end
