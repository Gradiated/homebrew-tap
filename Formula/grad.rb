# Updated by the release workflow in Gradiated/grad. Edit there, not here.
class Grad < Formula
  desc "CLI for grad: train, evaluate and ship small task-specific models"
  homepage "https://github.com/Gradiated/grad"
  version "0.9.1"
  license all_of: ["MIT", "BSD-3-Clause"]

  on_macos do
    on_arm do
      url "https://github.com/Gradiated/grad/releases/download/v0.9.1/grad-aarch64-apple-darwin.tar.gz"
      sha256 "6efb79ff8d98e74ebaf90b693c30ff68fe3afaa4034e8e308242eaac94ca5498"
    end
    on_intel do
      url "https://github.com/Gradiated/grad/releases/download/v0.9.1/grad-x86_64-apple-darwin.tar.gz"
      sha256 "9064a34d3f9f7818aac639754b934a8d955455722d8a560980e61f249bfd4aea"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Gradiated/grad/releases/download/v0.9.1/grad-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2565c01c1ad24659d05967f703b221b1b00a277b27d179ef2c41f36c0d9fbb8d"
    end
    on_intel do
      url "https://github.com/Gradiated/grad/releases/download/v0.9.1/grad-x86_64-unknown-linux-musl.tar.gz"
      sha256 "281ed65063aaa844d1592907fb956df10eae184f8dd3ace4ebb77a7ca9630755"
    end
  end

  def install
    bin.install "grad", "grad-server"
    generate_completions_from_executable(bin/"grad", "completion")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grad --version")
  end
end
