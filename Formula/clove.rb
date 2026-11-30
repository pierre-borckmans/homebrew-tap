# Rendered by .github/workflows/release.yml in pierre-borckmans/clove.
# Edit packaging/homebrew/clove.rb.in there, not this file.
class Clove < Formula
  desc "Copy-on-write git worktrees with dependencies already installed"
  homepage "https://github.com/pierre-borckmans/clove"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.36/clove-v0.1.36-aarch64-apple-darwin.tar.gz"
      sha256 "ce9f1c9ca3dde9e70e6bd4a08b5debd8cef052355d2b1ee76767b7b3a4aab082"
    end
    on_intel do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.36/clove-v0.1.36-x86_64-apple-darwin.tar.gz"
      sha256 "feb743fa7cbb9dfda0c23ffe1f39d5c1f67236abf9ea9191e174776e7c31aee5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.36/clove-v0.1.36-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6c478bfb1e1609c8dd1026f1ae051ec4a25a27a33cbcf2b4aaca904cb3a6f23e"
    end
    on_intel do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.36/clove-v0.1.36-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3d5287ea52c455b078069d8867f73201d97c65c4999c54a1725d906d4d46e22f"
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
