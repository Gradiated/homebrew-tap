# Updated by the release workflow in Gradiated/grad. Edit there, not here.
class Grad < Formula
  desc "CLI for grad: train, evaluate and ship small task-specific models"
  homepage "https://github.com/Gradiated/grad"
  version "0.2.0-alpha.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Gradiated/grad/releases/download/v0.2.0-alpha.5/grad-aarch64-apple-darwin.tar.gz"
      sha256 "60d0fc62e1728729c15487b7767ddc8ddfe7bc1b294d652b8132fe5ee3f8fcc3"
    end
    on_intel do
      url "https://github.com/Gradiated/grad/releases/download/v0.2.0-alpha.5/grad-x86_64-apple-darwin.tar.gz"
      sha256 "18f9bec40025eb764e27f594b0ad5fca589b7de3e7d2e3c9583b03ef16056a92"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Gradiated/grad/releases/download/v0.2.0-alpha.5/grad-aarch64-unknown-linux-musl.tar.gz"
      sha256 "219f0b41a0148ee110cf294fe0530bdda8dcb4c93a0b7900e4a02c69fee7d83b"
    end
    on_intel do
      url "https://github.com/Gradiated/grad/releases/download/v0.2.0-alpha.5/grad-x86_64-unknown-linux-musl.tar.gz"
      sha256 "db1298683b7e8895b1a071591f31b66d099aca35bef44b47a3e249efa9436f31"
    end
  end

  def install
    bin.install "grad"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grad --version")
  end
end
