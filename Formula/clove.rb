# Rendered by .github/workflows/release.yml in pierre-borckmans/clove.
# Edit packaging/homebrew/clove.rb.in there, not this file.
class Clove < Formula
  desc "Copy-on-write git worktrees with dependencies already installed"
  homepage "https://github.com/pierre-borckmans/clove"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.45/clove-v0.1.45-aarch64-apple-darwin.tar.gz"
      sha256 "9fae14a061c1dd677494668f8f01f98ca3773b6619a69e50e020bb07ea219200"
    end
    on_intel do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.45/clove-v0.1.45-x86_64-apple-darwin.tar.gz"
      sha256 "f802b169d1bcc732df709127e46e83882ed2fe28c9fa059005080c585cd93ae9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.45/clove-v0.1.45-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "38b4e397cd3ecd0d2c6e4aafddb54d131ad3bad8029572139b23fc07b1dbd25a"
    end
    on_intel do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.45/clove-v0.1.45-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2df0b4f87872459203a8a96072810d54b9b939c693a4525c3f6c7b8098cf2ca8"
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
