# Updated by the release workflow in Gradiated/grad. Edit there, not here.
class Grad < Formula
  desc "CLI for grad: train, evaluate and ship small task-specific models"
  homepage "https://github.com/Gradiated/grad"
  version "0.2.0-alpha.24"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Gradiated/grad/releases/download/v0.2.0-alpha.24/grad-aarch64-apple-darwin.tar.gz"
      sha256 "92faa06776afc71d8b8d2a4ba1ddf56b25884a356f6a8b78518cc9b1b61e9edc"
    end
    on_intel do
      url "https://github.com/Gradiated/grad/releases/download/v0.2.0-alpha.24/grad-x86_64-apple-darwin.tar.gz"
      sha256 "3c4dc89a6437e556204c7d337cf4d85499f125a9e72102b5fe5d68e651c4a590"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Gradiated/grad/releases/download/v0.2.0-alpha.24/grad-aarch64-unknown-linux-musl.tar.gz"
      sha256 "765dc73707275ed9ba8a6a41f368fa75dba274e2e05aecee195259343e3d1612"
    end
    on_intel do
      url "https://github.com/Gradiated/grad/releases/download/v0.2.0-alpha.24/grad-x86_64-unknown-linux-musl.tar.gz"
      sha256 "020c1ca7cc60757d15056ef317e0d3e4bf4c9fb23735289c6f07b26a429f45e5"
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
