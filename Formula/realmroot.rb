class Realmroot < Formula
  desc "Agent-native CLI for Realmroot resources and authorization"
  homepage "https://github.com/realmroot/cli"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/realmroot/cli/releases/download/v0.6.1/realmroot_0.6.1_darwin_arm64.tar.gz"
      sha256 "94e300f1583cc0b55ef2ac271e251fa71b317875746ec6a193c505541a80177b"
    else
      url "https://github.com/realmroot/cli/releases/download/v0.6.1/realmroot_0.6.1_darwin_amd64.tar.gz"
      sha256 "2b27140cbdaf2960048b4e91081fe967d6a7f3e1469c07b5bf09d8e42ff79926"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/realmroot/cli/releases/download/v0.6.1/realmroot_0.6.1_linux_arm64.tar.gz"
      sha256 "8d5ce5ff2e7154ffbc5082d8c3ea36b5896527e818d4eb303c516aea62951f74"
    else
      url "https://github.com/realmroot/cli/releases/download/v0.6.1/realmroot_0.6.1_linux_amd64.tar.gz"
      sha256 "244da27c51be2f76e49dcaa2c331da856589d5a7b56abaab2c57d63e7aef70d7"
    end
  end

  def install
    bin.install "realmroot"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/realmroot version")
  end
end
