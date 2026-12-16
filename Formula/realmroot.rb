class Realmroot < Formula
  desc "Agent-native CLI for Realmroot resources and authorization"
  homepage "https://github.com/realmroot/cli"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/realmroot/cli/releases/download/v0.7.2/realmroot_0.7.2_darwin_arm64.tar.gz"
      sha256 "031a1b8d288c28b61704c30d7efdae6ffd7fed958becb108898facccdfc5355e"
    else
      url "https://github.com/realmroot/cli/releases/download/v0.7.2/realmroot_0.7.2_darwin_amd64.tar.gz"
      sha256 "0d273466e9ce2e22aa834b1c397692fb79482d9b42a3d0ac9e546d67f20c7466"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/realmroot/cli/releases/download/v0.7.2/realmroot_0.7.2_linux_arm64.tar.gz"
      sha256 "bf426e3184f7cb700d2ab3b2cf781e1aa146c7b5664664beaaa467954eae6c70"
    else
      url "https://github.com/realmroot/cli/releases/download/v0.7.2/realmroot_0.7.2_linux_amd64.tar.gz"
      sha256 "5db717428ec2b953602fc1eb195c08f5a8cce5f146c23aa03813b4fc9fc49776"
    end
  end

  def install
    bin.install "realmroot"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/realmroot version")
  end
end
