# Updated by the release workflow in Gradiated/grad. Edit there, not here.
class Grad < Formula
  desc "CLI for grad: train, evaluate and ship small task-specific models"
  homepage "https://github.com/Gradiated/grad"
  version "0.4.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Gradiated/grad/releases/download/v0.4.2/grad-aarch64-apple-darwin.tar.gz"
      sha256 "513d10d670066a19089c1449d9067e52fa375fd6545458ec744d51fa29b10ab4"
    end
    on_intel do
      url "https://github.com/Gradiated/grad/releases/download/v0.4.2/grad-x86_64-apple-darwin.tar.gz"
      sha256 "f105362f8b9a77103c6c5f4ff587d9979689a22ab1fdffb60517742d4b7280c0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Gradiated/grad/releases/download/v0.4.2/grad-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ecd1fa852eafdec4de00c1cd9fdd1444a85cba6c02d9e466819c78a3175ed802"
    end
    on_intel do
      url "https://github.com/Gradiated/grad/releases/download/v0.4.2/grad-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d936bde76cf38d2a72bba35c26f5322a6fa6d211570e82a3dc20ca2aee3bd137"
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
