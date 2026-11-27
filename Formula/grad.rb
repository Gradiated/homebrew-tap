# Updated by the release workflow in Gradiated/grad. Edit there, not here.
class Grad < Formula
  desc "CLI for grad: train, evaluate and ship small task-specific models"
  homepage "https://github.com/Gradiated/grad"
  version "0.2.0-alpha.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Gradiated/grad/releases/download/v0.2.0-alpha.4/grad-aarch64-apple-darwin.tar.gz"
      sha256 "858ec16dbfb515c1590fdbfaa0ca196529d439cc95c819e667572135643ec904"
    end
    on_intel do
      url "https://github.com/Gradiated/grad/releases/download/v0.2.0-alpha.4/grad-x86_64-apple-darwin.tar.gz"
      sha256 "4134d688cb32d45556281652086667efe15a57841260bd394be1965a9a9f8b45"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Gradiated/grad/releases/download/v0.2.0-alpha.4/grad-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e04932df431f5be3f9e840d2b04ea28d00f3facc2f951c767b73b12fe62324e9"
    end
    on_intel do
      url "https://github.com/Gradiated/grad/releases/download/v0.2.0-alpha.4/grad-x86_64-unknown-linux-musl.tar.gz"
      sha256 "be3dd6caff14ad5e2c4b7978a49c6a238ea15f877c200b78a45711f4e2ea0d49"
    end
  end

  def install
    bin.install "grad"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grad --version")
  end
end
