# Updated by the release workflow in Gradiated/grad. Edit there, not here.
class Grad < Formula
  desc "CLI for grad: train, evaluate and ship small task-specific models"
  homepage "https://github.com/Gradiated/grad"
  version "0.14.0"
  license all_of: ["MIT", "BSD-3-Clause"]

  on_macos do
    on_arm do
      url "https://github.com/Gradiated/grad/releases/download/v0.14.0/grad-aarch64-apple-darwin.tar.gz"
      sha256 "2706e1f7924fc49ac1773c02be37b22905611233d6ce97233cd1e70ce760b1b7"
    end
    on_intel do
      url "https://github.com/Gradiated/grad/releases/download/v0.14.0/grad-x86_64-apple-darwin.tar.gz"
      sha256 "9655025d64a4166abedcdd2891f9c236e03e657799672630ad8ae820d08e6578"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Gradiated/grad/releases/download/v0.14.0/grad-aarch64-unknown-linux-musl.tar.gz"
      sha256 "0c9b5080f1dd6c54cda532aa50bb3c02f8a2e9ca6296ac866660e94b5fff7da0"
    end
    on_intel do
      url "https://github.com/Gradiated/grad/releases/download/v0.14.0/grad-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e768f36100571bb8bec9103e7b801204dd903abe3236e44691aba94ebf1eaaae"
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
