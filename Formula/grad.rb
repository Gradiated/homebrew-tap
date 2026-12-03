# Updated by the release workflow in Gradiated/grad. Edit there, not here.
class Grad < Formula
  desc "CLI for grad: train, evaluate and ship small task-specific models"
  homepage "https://github.com/Gradiated/grad"
  version "0.2.0-alpha.18"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Gradiated/grad/releases/download/v0.2.0-alpha.18/grad-aarch64-apple-darwin.tar.gz"
      sha256 "8ac87659a024f07a2c66dd2da206f81639bffadfd2d939b0c49312151905cd6e"
    end
    on_intel do
      url "https://github.com/Gradiated/grad/releases/download/v0.2.0-alpha.18/grad-x86_64-apple-darwin.tar.gz"
      sha256 "039b417b6b6b43d7647f5bf5a6c5ad961454a362d11feca9e8cfd202926f6a73"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Gradiated/grad/releases/download/v0.2.0-alpha.18/grad-aarch64-unknown-linux-musl.tar.gz"
      sha256 "aa27ff3be391dc42f199556340c5479bf5e08a9a697ca14cc069b3197598f1c5"
    end
    on_intel do
      url "https://github.com/Gradiated/grad/releases/download/v0.2.0-alpha.18/grad-x86_64-unknown-linux-musl.tar.gz"
      sha256 "3c5b5706e9df84d9be56e22e1a40a7fd9b339f4a01aed1d2d42c5c537c544ad5"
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
