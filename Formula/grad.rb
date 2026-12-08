# Updated by the release workflow in Gradiated/grad. Edit there, not here.
class Grad < Formula
  desc "CLI for grad: train, evaluate and ship small task-specific models"
  homepage "https://github.com/Gradiated/grad"
  version "0.2.0-alpha.25"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Gradiated/grad/releases/download/v0.2.0-alpha.25/grad-aarch64-apple-darwin.tar.gz"
      sha256 "3b6a438b3ea6753e5bb2909a3b27be38dba8431edc737124e4956aca819efa05"
    end
    on_intel do
      url "https://github.com/Gradiated/grad/releases/download/v0.2.0-alpha.25/grad-x86_64-apple-darwin.tar.gz"
      sha256 "db59b4b44ff8ce54b9f6fe0c25a6304d6661b70cfe585f20fd144d6f75d687ef"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Gradiated/grad/releases/download/v0.2.0-alpha.25/grad-aarch64-unknown-linux-musl.tar.gz"
      sha256 "6a0ca854552a59559e9edb9d1e66ceb77a52eca4cabbe37a9da92ada56e40695"
    end
    on_intel do
      url "https://github.com/Gradiated/grad/releases/download/v0.2.0-alpha.25/grad-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d16523887c166a7e12edcb5c6f51f4e23611e52c797beaf0701623b7033e0662"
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
