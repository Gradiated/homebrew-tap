# Updated by the release workflow in Gradiated/grad. Edit there, not here.
class Grad < Formula
  desc "CLI for grad: train, evaluate and ship small task-specific models"
  homepage "https://github.com/Gradiated/grad"
  version "0.13.0"
  license all_of: ["MIT", "BSD-3-Clause"]

  on_macos do
    on_arm do
      url "https://github.com/Gradiated/grad/releases/download/v0.13.0/grad-aarch64-apple-darwin.tar.gz"
      sha256 "29c5229a77dc237926571fdf421579949d3c81158b4b08dc5fa16ee75eb9da2a"
    end
    on_intel do
      url "https://github.com/Gradiated/grad/releases/download/v0.13.0/grad-x86_64-apple-darwin.tar.gz"
      sha256 "999b5a8a5b652044788a2edea7409c261667622a7ebb05776ff94940f087207c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Gradiated/grad/releases/download/v0.13.0/grad-aarch64-unknown-linux-musl.tar.gz"
      sha256 "aa74ec6d250e0271dbe4e16c12b74d965383e3c8edf686e4aa84c03761bd0260"
    end
    on_intel do
      url "https://github.com/Gradiated/grad/releases/download/v0.13.0/grad-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8c3478e085e381937c3006eac2e0d368f1c7de3598356e6179c45415549a188f"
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
