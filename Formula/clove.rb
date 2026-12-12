# Rendered by .github/workflows/release.yml in pierre-borckmans/clove.
# Edit packaging/homebrew/clove.rb.in there, not this file.
class Clove < Formula
  desc "Copy-on-write git worktrees with dependencies already installed"
  homepage "https://github.com/pierre-borckmans/clove"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.47/clove-v0.1.47-aarch64-apple-darwin.tar.gz"
      sha256 "fac2168785356d197cc72ee9cbbccaae566da3b68e44dab411095cf30d46442b"
    end
    on_intel do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.47/clove-v0.1.47-x86_64-apple-darwin.tar.gz"
      sha256 "e086debd377aee51c5e1628f5416e6560368cee60510d2bf9f1c589cbe3931e9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.47/clove-v0.1.47-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "38d3ac3e31a78d2a6f8b035c029711e8c325bc2ef47c7edf8603135dda3271fc"
    end
    on_intel do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.47/clove-v0.1.47-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "65ea5beaafaf777a465baac819f59212e9b0adf69a56885abc95635c26784d44"
    end
  end

  def install
    bin.install "clove"
    # clove completes dynamically (clap's COMPLETE=<shell>).
    generate_completions_from_executable(bin/"clove", shell_parameter_format: :clap)
  end

  def caveats
    s = <<~EOS
      Let clove cd into new clones (adds one line to your shell rc):
        clove shell-init --install

      Then, in a git repository:
        clove init
        clove new <branch>
    EOS
    if OS.linux?
      s += <<~EOS

        On Linux, clove keeps each repo's clones in a btrfs image. Install
        btrfs-progs from your distribution (e.g. `sudo apt install btrfs-progs`).
      EOS
    end
    s
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/clove --version")
    assert_match "init", shell_output("#{bin}/clove --help")
  end
end
