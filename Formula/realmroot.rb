class Realmroot < Formula
  desc "Agent-native CLI for Realmroot resources and authorization"
  homepage "https://github.com/realmroot/cli"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/realmroot/cli/releases/download/v0.7.3/realmroot_0.7.3_darwin_arm64.tar.gz"
      sha256 "e49fbdb45fda75e57fe4b8cbae2ec5f4a03c0bf434f4f7542dd2c6837a8fb65b"
    else
      url "https://github.com/realmroot/cli/releases/download/v0.7.3/realmroot_0.7.3_darwin_amd64.tar.gz"
      sha256 "5e40f015c42d015905265614b5c64321db97430b0ed2901189c10de692361e32"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/realmroot/cli/releases/download/v0.7.3/realmroot_0.7.3_linux_arm64.tar.gz"
      sha256 "d473d3abef2e5539f12be04e1c90cd2cd0a2ee801c2633eaa73e9d50b7602907"
    else
      url "https://github.com/realmroot/cli/releases/download/v0.7.3/realmroot_0.7.3_linux_amd64.tar.gz"
      sha256 "82a5441686c6d30186436c616cb740bbf86daf58bf4207496285ef69360358d8"
    end
  end

  def install
    bin.install "realmroot"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/realmroot version")
  end
end
