# Rendered from packaging/homebrew/vitro.rb in lambdalisue/vitro by its release
# workflow, which fills in the version and the checksum of each archive the
# release attached. Edit it there: every release overwrites the tap's copy.
class Vitro < Formula
  desc "Disposable development VMs driven from a CLI"
  homepage "https://github.com/lambdalisue/vitro"
  version "0.6.8"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lambdalisue/vitro/releases/download/v0.6.8/vitro-v0.6.8-aarch64-apple-darwin.tar.gz"
      sha256 "d70c22dd5483af1230ca9d719f252916e1660a1786aa9a34821110f613299fa3"
    end
    on_intel do
      url "https://github.com/lambdalisue/vitro/releases/download/v0.6.8/vitro-v0.6.8-x86_64-apple-darwin.tar.gz"
      sha256 "f3c48634e804572deeea76c7e97643e53895cf6909846ed843a85091dd57ba44"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lambdalisue/vitro/releases/download/v0.6.8/vitro-v0.6.8-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b0567754630fe714edc6983f381f02e66bf2e3acea5e8072698e950151b1c19e"
    end
    on_intel do
      url "https://github.com/lambdalisue/vitro/releases/download/v0.6.8/vitro-v0.6.8-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9b6277d3927bbe0918a6bb8118d41bbf0e820733da156593c05aa917cfa9d0e0"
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
