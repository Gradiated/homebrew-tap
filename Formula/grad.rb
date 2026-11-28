# Updated by the release workflow in Gradiated/grad. Edit there, not here.
class Grad < Formula
  desc "CLI for grad: train, evaluate and ship small task-specific models"
  homepage "https://github.com/Gradiated/grad"
  version "0.2.0-alpha.8"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Gradiated/grad/releases/download/v0.2.0-alpha.8/grad-aarch64-apple-darwin.tar.gz"
      sha256 "aad6637d8ae11eafe4b3bc5df13c499c9652ff0979a15ab7bfe4228793bcd04c"
    end
    on_intel do
      url "https://github.com/Gradiated/grad/releases/download/v0.2.0-alpha.8/grad-x86_64-apple-darwin.tar.gz"
      sha256 "01876e1d06a8bdef1cba3d4067c37a782fbc9df37adf50f592be059ed42b931e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Gradiated/grad/releases/download/v0.2.0-alpha.8/grad-aarch64-unknown-linux-musl.tar.gz"
      sha256 "71cb16668a8e71e0421a4e20eb0bae573381c7701cf9ad42a9f533ecae7e97a5"
    end
    on_intel do
      url "https://github.com/Gradiated/grad/releases/download/v0.2.0-alpha.8/grad-x86_64-unknown-linux-musl.tar.gz"
      sha256 "310aba9c6ec595abf6a92557b8aae524393378f2e4649479cbafee8760e485b5"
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
