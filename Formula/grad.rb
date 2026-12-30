# Updated by the release workflow in Gradiated/grad. Edit there, not here.
class Grad < Formula
  desc "CLI for grad: train, evaluate and ship small task-specific models"
  homepage "https://github.com/Gradiated/grad"
  version "0.13.1"
  license all_of: ["MIT", "BSD-3-Clause"]

  on_macos do
    on_arm do
      url "https://github.com/Gradiated/grad/releases/download/v0.13.1/grad-aarch64-apple-darwin.tar.gz"
      sha256 "3f4cf1dfd3e68f22716532af6841e67d109229eac7275173fc51f884334a245e"
    end
    on_intel do
      url "https://github.com/Gradiated/grad/releases/download/v0.13.1/grad-x86_64-apple-darwin.tar.gz"
      sha256 "0462bffee98e47c29198c214016be5c8373fc37a002c32bef1b71f1a618f13c1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Gradiated/grad/releases/download/v0.13.1/grad-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5ac504f66886bf25807a7b2394755899802a65144982e02583b66aca2b9c4e0e"
    end
    on_intel do
      url "https://github.com/Gradiated/grad/releases/download/v0.13.1/grad-x86_64-unknown-linux-musl.tar.gz"
      sha256 "15d6f7b5d1e0a2771a35a93d26c6459dc6f5fed7b87045c551d7bfdb0732969e"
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
