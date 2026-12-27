# Updated by the release workflow in Gradiated/grad. Edit there, not here.
class Grad < Formula
  desc "CLI for grad: train, evaluate and ship small task-specific models"
  homepage "https://github.com/Gradiated/grad"
  version "0.12.0"
  license all_of: ["MIT", "BSD-3-Clause"]

  on_macos do
    on_arm do
      url "https://github.com/Gradiated/grad/releases/download/v0.12.0/grad-aarch64-apple-darwin.tar.gz"
      sha256 "610377b2e0c4bc3cfeaa60d618c6564d43bb0b26e638c18ad445c663806b87c2"
    end
    on_intel do
      url "https://github.com/Gradiated/grad/releases/download/v0.12.0/grad-x86_64-apple-darwin.tar.gz"
      sha256 "46d8153aaf91c12eee75818b17ffd3de8ecc41386b497b926a8c9d9bd63e1296"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Gradiated/grad/releases/download/v0.12.0/grad-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c5083fccf8a12bd6f9813723129629884f0c87b88c29b066972e9b3a14b176e3"
    end
    on_intel do
      url "https://github.com/Gradiated/grad/releases/download/v0.12.0/grad-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6cc13ad587b9b81325ec557777050cfde520b492d5cf75d02d61fad9dd450fea"
    end
  end

  def install
    bin.install "grad", "grad-server"
    bin.install "grad-mlx", "mlx.metallib" if File.exist?("grad-mlx")
    generate_completions_from_executable(bin/"grad", "completion")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grad --version")
  end
end
