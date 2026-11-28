# Rendered from packaging/homebrew/vitro.rb in lambdalisue/vitro by its release
# workflow, which fills in the version and the checksum of each archive the
# release attached. Edit it there: every release overwrites the tap's copy.
class Vitro < Formula
  desc "Disposable development VMs driven from a CLI"
  homepage "https://github.com/lambdalisue/vitro"
  version "0.6.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lambdalisue/vitro/releases/download/v0.6.4/vitro-v0.6.4-aarch64-apple-darwin.tar.gz"
      sha256 "50e9402bb7f5bba74415af3ea4bdf2e698f5daa3f4e7d63b1ac3e104e3ad2758"
    end
    on_intel do
      url "https://github.com/lambdalisue/vitro/releases/download/v0.6.4/vitro-v0.6.4-x86_64-apple-darwin.tar.gz"
      sha256 "639fd8ba7cfebb33d3c2d9b7115c1335b308c26d55299a9f0866d9998c8e57c2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lambdalisue/vitro/releases/download/v0.6.4/vitro-v0.6.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9242984b98173f939391474f7a545ced4bb62c91c950fc03a6e504bd9bd5ce36"
    end
    on_intel do
      url "https://github.com/lambdalisue/vitro/releases/download/v0.6.4/vitro-v0.6.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9eddb16c072d77152946110fd7d09d97f49f5d5a45dfbc328e02c59edc8c5f98"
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
