# Rendered by .github/workflows/release.yml in pierre-borckmans/clove.
# Edit packaging/homebrew/clove.rb.in there, not this file.
class Clove < Formula
  desc "Copy-on-write git worktrees with dependencies already installed"
  homepage "https://github.com/pierre-borckmans/clove"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.50/clove-v0.1.50-aarch64-apple-darwin.tar.gz"
      sha256 "736c5e1dbf44e17a38bdb12ef5b6c17e8a03e3330bdd2de2f7319c5c1cfc74d7"
    end
    on_intel do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.50/clove-v0.1.50-x86_64-apple-darwin.tar.gz"
      sha256 "564f011f9740aab7d81498b8fc02bffea96ff8b1e47b47bd7815032f23addcb5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.50/clove-v0.1.50-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d4135141a6528978e25359a811ae9782784fea94c82a2a92d9e893bd48efc7e1"
    end
    on_intel do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.50/clove-v0.1.50-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fe9a923a0dcd2c19fb042e6745ab114d59c0472e3d35807c3b40c9b86dd473cb"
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
