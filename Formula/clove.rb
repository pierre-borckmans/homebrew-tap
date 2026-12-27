# Rendered by .github/workflows/release.yml in pierre-borckmans/clove.
# Edit packaging/homebrew/clove.rb.in there, not this file.
class Clove < Formula
  desc "Copy-on-write git worktrees with dependencies already installed"
  homepage "https://github.com/pierre-borckmans/clove"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.69/clove-v0.1.69-aarch64-apple-darwin.tar.gz"
      sha256 "679adaf85cf0824986877e060689b47782f714ae997aeb05d32faf4801a0949c"
    end
    on_intel do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.69/clove-v0.1.69-x86_64-apple-darwin.tar.gz"
      sha256 "72eb9ebb1ddef472d9aaf851950633ba1a4524f816eeeb2eb6122bb1600111c2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.69/clove-v0.1.69-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "22b5e9933ab60cd25b9bf0c7772334077b984a89d2b3cd48eeb444e0742c5809"
    end
    on_intel do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.69/clove-v0.1.69-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1de8ab626b40b3559e9324bfb0e4af9f1bfe378eb68b43d4ff61ccf007c418bd"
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
