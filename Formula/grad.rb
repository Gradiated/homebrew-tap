# Updated by the release workflow in Gradiated/grad. Edit there, not here.
class Grad < Formula
  desc "CLI for grad: train, evaluate and ship small task-specific models"
  homepage "https://github.com/Gradiated/grad"
  version "0.2.0-alpha.26"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Gradiated/grad/releases/download/v0.2.0-alpha.26/grad-aarch64-apple-darwin.tar.gz"
      sha256 "d868702f3bbe313bf0e4eb9db86b12ba51eb832b7e5ae47a949816a1e5c0e934"
    end
    on_intel do
      url "https://github.com/Gradiated/grad/releases/download/v0.2.0-alpha.26/grad-x86_64-apple-darwin.tar.gz"
      sha256 "e9a5f489fffda3d0e3d7c1b477eea7d692d556a2e88bb36fefd82ef5642074f7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Gradiated/grad/releases/download/v0.2.0-alpha.26/grad-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b406ea385880a92ac4a6502245fcc5f4077cb0ee1011afc840d95550a236c5de"
    end
    on_intel do
      url "https://github.com/Gradiated/grad/releases/download/v0.2.0-alpha.26/grad-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ac28f722907cd26c1021ffaed8402f83fcfb0a40458efc54c5f6e8211c997071"
    end
  end

  def install
    bin.install "grad"
    generate_completions_from_executable(bin/"grad", "completion")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grad --version")
  end
end
