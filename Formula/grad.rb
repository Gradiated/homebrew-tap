# Updated by the release workflow in Gradiated/grad. Edit there, not here.
class Grad < Formula
  desc "CLI for grad: train, evaluate and ship small task-specific models"
  homepage "https://github.com/Gradiated/grad"
  version "0.10.0"
  license all_of: ["MIT", "BSD-3-Clause"]

  on_macos do
    on_arm do
      url "https://github.com/Gradiated/grad/releases/download/v0.10.0/grad-aarch64-apple-darwin.tar.gz"
      sha256 "7a7159f0c35a5bc4e7e1ff305d01734901cc22b375c66bd242708035108b7839"
    end
    on_intel do
      url "https://github.com/Gradiated/grad/releases/download/v0.10.0/grad-x86_64-apple-darwin.tar.gz"
      sha256 "3843c4528a010ee8925ff9db0d1df9f00f69237ff84d1c63ee10949f492b7cec"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Gradiated/grad/releases/download/v0.10.0/grad-aarch64-unknown-linux-musl.tar.gz"
      sha256 "85dc3dff79fb302d1d24b2638fb3ed18b18d1149de30f254c433653f800b3a16"
    end
    on_intel do
      url "https://github.com/Gradiated/grad/releases/download/v0.10.0/grad-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9b39b80991632461b2ea94b016761f75938d5d7cd7296fb3b97cac79c6e55aeb"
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
