# Updated by the release workflow in Gradiated/grad. Edit there, not here.
class Grad < Formula
  desc "CLI for grad: train, evaluate and ship small task-specific models"
  homepage "https://github.com/Gradiated/grad"
  version "0.9.0"
  license all_of: ["MIT", "BSD-3-Clause"]

  on_macos do
    on_arm do
      url "https://github.com/Gradiated/grad/releases/download/v0.9.0/grad-aarch64-apple-darwin.tar.gz"
      sha256 "d37414d881e94c23d173ceaa1220e885458ba54147d1997b27af8ca81afb4847"
    end
    on_intel do
      url "https://github.com/Gradiated/grad/releases/download/v0.9.0/grad-x86_64-apple-darwin.tar.gz"
      sha256 "6792ed28c1a74945ebae1451fc760195d98f87432c4dd18fdff7c11cbe5d393c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Gradiated/grad/releases/download/v0.9.0/grad-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b36e5e5ef49ebf87505f518d673672a45f48c088b7bdc71f3f417dd8a963f707"
    end
    on_intel do
      url "https://github.com/Gradiated/grad/releases/download/v0.9.0/grad-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4fc01069d9551096d100db632bf3e6dfdb394afaf69a6eee82be3a75087ccc8b"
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
