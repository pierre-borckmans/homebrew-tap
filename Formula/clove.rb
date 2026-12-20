# Rendered by .github/workflows/release.yml in pierre-borckmans/clove.
# Edit packaging/homebrew/clove.rb.in there, not this file.
class Clove < Formula
  desc "Copy-on-write git worktrees with dependencies already installed"
  homepage "https://github.com/pierre-borckmans/clove"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.62/clove-v0.1.62-aarch64-apple-darwin.tar.gz"
      sha256 "c24cc909287cb375e1f5a27e189decf27d0a0bfcd343ebb87dce9e6ef25f43eb"
    end
    on_intel do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.62/clove-v0.1.62-x86_64-apple-darwin.tar.gz"
      sha256 "411b57715eebe8c9a5eeaff1d81189a48554b8d42e7755f01e0714582d6b2640"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.62/clove-v0.1.62-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "07a6912c274af03b38c262b54c991ab1b9a1e7c3fd689c0f1db6e190c9b06211"
    end
    on_intel do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.62/clove-v0.1.62-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b32aa68105d6865b03df9e698a67b32f5371ea218afa53ff9cae17e290cd0864"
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
