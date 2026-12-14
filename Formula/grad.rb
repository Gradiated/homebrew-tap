# Updated by the release workflow in Gradiated/grad. Edit there, not here.
class Grad < Formula
  desc "CLI for grad: train, evaluate and ship small task-specific models"
  homepage "https://github.com/Gradiated/grad"
  version "0.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Gradiated/grad/releases/download/v0.4.0/grad-aarch64-apple-darwin.tar.gz"
      sha256 "23d4eb7a85503315358d19373ff6a5d2b8a3eec07934d0bdbae4076ef4cc708e"
    end
    on_intel do
      url "https://github.com/Gradiated/grad/releases/download/v0.4.0/grad-x86_64-apple-darwin.tar.gz"
      sha256 "57479958afd72135dfcb2c3f3b467a0e7da6cd6ba154d523ca39bcb8d42e4c94"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Gradiated/grad/releases/download/v0.4.0/grad-aarch64-unknown-linux-musl.tar.gz"
      sha256 "08135702e6ef0fea0fe84e77a6a6a69ea966517c28fa05c6ef1cd98f4860d665"
    end
    on_intel do
      url "https://github.com/Gradiated/grad/releases/download/v0.4.0/grad-x86_64-unknown-linux-musl.tar.gz"
      sha256 "247459e8105fa494e0b9b399ac9fbe499cf240320bcd61c7445000ede567d6ca"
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
