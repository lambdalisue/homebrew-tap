# Rendered from packaging/homebrew/vitro.rb in lambdalisue/vitro by its release
# workflow, which fills in the version and the checksum of each archive the
# release attached. Edit it there: every release overwrites the tap's copy.
class Vitro < Formula
  desc "Disposable development VMs driven from a CLI"
  homepage "https://github.com/lambdalisue/vitro"
  version "0.6.6"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lambdalisue/vitro/releases/download/v0.6.6/vitro-v0.6.6-aarch64-apple-darwin.tar.gz"
      sha256 "aa96e2ecec06dddd2c95a464e9944de391430328184dbcdd511e2d3ccf09c793"
    end
    on_intel do
      url "https://github.com/lambdalisue/vitro/releases/download/v0.6.6/vitro-v0.6.6-x86_64-apple-darwin.tar.gz"
      sha256 "ad6f69f23e8ab14da1757875017ed91dc65e90afaec13b1bb762fc011c1e9ebd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lambdalisue/vitro/releases/download/v0.6.6/vitro-v0.6.6-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f415292299561b1991be987b4c90118942c8fa74c654e9e01c6e355a363ef96a"
    end
    on_intel do
      url "https://github.com/lambdalisue/vitro/releases/download/v0.6.6/vitro-v0.6.6-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1273abd819eb946216ab809759aa22ef9326adf588b604d599f951b25996d20d"
    end
  end

  # Every QEMU guest needs it, and it brings the UEFI firmware an aarch64
  # guest boots from.
  depends_on "qemu"

  def install
    bin.install "vitro"
    generate_completions_from_executable(bin/"vitro", "completions")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/vitro --version")
  end
end
