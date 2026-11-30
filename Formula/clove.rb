# Rendered by .github/workflows/release.yml in pierre-borckmans/clove.
# Edit packaging/homebrew/clove.rb.in there, not this file.
class Clove < Formula
  desc "Copy-on-write git worktrees with dependencies already installed"
  homepage "https://github.com/pierre-borckmans/clove"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.35/clove-v0.1.35-aarch64-apple-darwin.tar.gz"
      sha256 "3e3a5fe3294ae617e48859bb0155bfeca44ba0a9776900f5da092764556c710a"
    end
    on_intel do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.35/clove-v0.1.35-x86_64-apple-darwin.tar.gz"
      sha256 "e603d8918408c9eecc1b818db8bc790640c6963485fc8daf1678eb68be80bd9e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.35/clove-v0.1.35-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "67df093bdf2963cfe911d751756d50136e70bfb0183fbe04b1503210a399b4d4"
    end
    on_intel do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.35/clove-v0.1.35-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d2de147d2b09427d1a55e279af36ae79a592a98e98f729312fc19207a07a0027"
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
