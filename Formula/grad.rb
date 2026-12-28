# Updated by the release workflow in Gradiated/grad. Edit there, not here.
class Grad < Formula
  desc "CLI for grad: train, evaluate and ship small task-specific models"
  homepage "https://github.com/Gradiated/grad"
  version "0.12.1"
  license all_of: ["MIT", "BSD-3-Clause"]

  on_macos do
    on_arm do
      url "https://github.com/Gradiated/grad/releases/download/v0.12.1/grad-aarch64-apple-darwin.tar.gz"
      sha256 "b7adbe2a5f50332ed139437621044f84ced9576e117fd102e728668ab1a8c41d"
    end
    on_intel do
      url "https://github.com/Gradiated/grad/releases/download/v0.12.1/grad-x86_64-apple-darwin.tar.gz"
      sha256 "05a33500d65e401a3a0194267f27d904cc6527019a067161d47acff9eb230f2c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Gradiated/grad/releases/download/v0.12.1/grad-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f2effd143720a35c8dd6085b7372d5c4f9121f40dfb51d638369d78f1e013b5b"
    end
    on_intel do
      url "https://github.com/Gradiated/grad/releases/download/v0.12.1/grad-x86_64-unknown-linux-musl.tar.gz"
      sha256 "35f1d5d79f8bb9837c8c4cd0ff26f295ef861db42901eb65a0500f5020babbf7"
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
