# Rendered from packaging/homebrew/vitro.rb in lambdalisue/vitro by its release
# workflow, which fills in the version and the checksum of each archive the
# release attached. Edit it there: every release overwrites the tap's copy.
class Vitro < Formula
  desc "Disposable development VMs driven from a CLI"
  homepage "https://github.com/lambdalisue/vitro"
  version "0.6.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lambdalisue/vitro/releases/download/v0.6.5/vitro-v0.6.5-aarch64-apple-darwin.tar.gz"
      sha256 "c7376c145dedfa93286669124478369e52e4c12f654e2a6a4a84c077f5f0fab4"
    end
    on_intel do
      url "https://github.com/lambdalisue/vitro/releases/download/v0.6.5/vitro-v0.6.5-x86_64-apple-darwin.tar.gz"
      sha256 "a780c0d78c486930dcc6353ba5693ff06d7ff626a73bbf9b630706ac57be6020"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lambdalisue/vitro/releases/download/v0.6.5/vitro-v0.6.5-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b5a9ceb241a5f24f82d57f0a8eaa834ebae0f3823d39652b533be1f9193ddffa"
    end
    on_intel do
      url "https://github.com/lambdalisue/vitro/releases/download/v0.6.5/vitro-v0.6.5-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "508916658ef402ac4efd3023f6cb9edddf07e379586195d9ace935345af1e170"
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
