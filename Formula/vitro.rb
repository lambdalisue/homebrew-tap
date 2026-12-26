# Rendered from packaging/homebrew/vitro.rb in lambdalisue/vitro by its release
# workflow, which fills in the version and the checksum of each archive the
# release attached. Edit it there: every release overwrites the tap's copy.
class Vitro < Formula
  desc "Disposable development VMs driven from a CLI"
  homepage "https://github.com/lambdalisue/vitro"
  version "0.6.7"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lambdalisue/vitro/releases/download/v0.6.7/vitro-v0.6.7-aarch64-apple-darwin.tar.gz"
      sha256 "4f1d08c8db8f704c753d59f89c6dbde04eaf4ed0e66288a760428b57cb691cf7"
    end
    on_intel do
      url "https://github.com/lambdalisue/vitro/releases/download/v0.6.7/vitro-v0.6.7-x86_64-apple-darwin.tar.gz"
      sha256 "0281b4c73a8acaab5c37b0c8c56cbb455e94ec1d30bc86b8cae865d16bb88b45"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lambdalisue/vitro/releases/download/v0.6.7/vitro-v0.6.7-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "144506095f9f49a471e93044f277d469846f53290ef27d2fde12b3732b36a2f0"
    end
    on_intel do
      url "https://github.com/lambdalisue/vitro/releases/download/v0.6.7/vitro-v0.6.7-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9348e360782e020e17773f4026def0fac64c5a535d690bf563b557e984edd9a8"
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
