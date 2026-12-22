# Rendered by .github/workflows/release.yml in pierre-borckmans/clove.
# Edit packaging/homebrew/clove.rb.in there, not this file.
class Clove < Formula
  desc "Copy-on-write git worktrees with dependencies already installed"
  homepage "https://github.com/pierre-borckmans/clove"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.65/clove-v0.1.65-aarch64-apple-darwin.tar.gz"
      sha256 "9d4b44f7b42c4d00ff9cad15d120e4a181c05bcf575083441e702fdf66b13866"
    end
    on_intel do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.65/clove-v0.1.65-x86_64-apple-darwin.tar.gz"
      sha256 "1710b8f382f3a8d33a95f67f6e706b0935ddef7f46ffe1bffb25df22d9d3acbf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.65/clove-v0.1.65-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "73a74c9b5177c2a88d83374b98b9685217a5cbf2f3de70953b7c25619546f257"
    end
    on_intel do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.65/clove-v0.1.65-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9ad4f3113258a45a7cbbf5f56c90f33fb48e54e7309c6515020de4fc572b3949"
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
