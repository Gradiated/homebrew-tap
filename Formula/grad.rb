# Updated by the release workflow in Gradiated/grad. Edit there, not here.
class Grad < Formula
  desc "CLI for grad: train, evaluate and ship small task-specific models"
  homepage "https://github.com/Gradiated/grad"
  version "0.4.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Gradiated/grad/releases/download/v0.4.1/grad-aarch64-apple-darwin.tar.gz"
      sha256 "3ebdf506d3925b48dfb2a990d928ece53cca9835220c290907fa6a431c8d868a"
    end
    on_intel do
      url "https://github.com/Gradiated/grad/releases/download/v0.4.1/grad-x86_64-apple-darwin.tar.gz"
      sha256 "a6779dfb33dfa319d42c0198475bb2152cfc7b7cedd44d0655fb8fadf0476a1c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Gradiated/grad/releases/download/v0.4.1/grad-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e6bca20061611421edd42b009930b58dcd72a19b6f6786f31d079ecaa3b92d1a"
    end
    on_intel do
      url "https://github.com/Gradiated/grad/releases/download/v0.4.1/grad-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4a70769ba965d0009e887e05d99a7594d9d4e5a07190b8452217118bf4d24f76"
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
