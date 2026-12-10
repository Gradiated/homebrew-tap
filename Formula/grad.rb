# Updated by the release workflow in Gradiated/grad. Edit there, not here.
class Grad < Formula
  desc "CLI for grad: train, evaluate and ship small task-specific models"
  homepage "https://github.com/Gradiated/grad"
  version "0.2.0-alpha.27"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Gradiated/grad/releases/download/v0.2.0-alpha.27/grad-aarch64-apple-darwin.tar.gz"
      sha256 "87e7914ff33c10ba5007f21ae6a582fcf9d5042d038eaf098010f4088a47e1db"
    end
    on_intel do
      url "https://github.com/Gradiated/grad/releases/download/v0.2.0-alpha.27/grad-x86_64-apple-darwin.tar.gz"
      sha256 "606d993048f750172a7d18a957d8f105629c47eb5edae88d9cf7421616405f3b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Gradiated/grad/releases/download/v0.2.0-alpha.27/grad-aarch64-unknown-linux-musl.tar.gz"
      sha256 "fcb709a2a5f3af497f1b92a864f62fd4c4e2bd7792c30512cb6c7ec0416887c8"
    end
    on_intel do
      url "https://github.com/Gradiated/grad/releases/download/v0.2.0-alpha.27/grad-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b886db3ebddf8adaf6d9e2ecafbed5198cbb6b279c4abb203d8bac592537a28c"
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
