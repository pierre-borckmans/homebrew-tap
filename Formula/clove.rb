# Rendered by .github/workflows/release.yml in pierre-borckmans/clove.
# Edit packaging/homebrew/clove.rb.in there, not this file.
class Clove < Formula
  desc "Copy-on-write git worktrees with dependencies already installed"
  homepage "https://github.com/pierre-borckmans/clove"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.52/clove-v0.1.52-aarch64-apple-darwin.tar.gz"
      sha256 "34627ba7ab8062c0b498a27f170e510cc3a09041229765cc5852c4482f779779"
    end
    on_intel do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.52/clove-v0.1.52-x86_64-apple-darwin.tar.gz"
      sha256 "09f27b6103c81e8ad6c752666be373fe49922ac434c1e196b8138bbe86ecb440"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.52/clove-v0.1.52-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6dd1b415cb293fecef26a24afd5a5f06d2997e8154436a1a331281bc2ea8263f"
    end
    on_intel do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.52/clove-v0.1.52-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "aad942ff340ce7b9d74f81218f9722d1a65061536014bb4943f1485a0d53ddbf"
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
