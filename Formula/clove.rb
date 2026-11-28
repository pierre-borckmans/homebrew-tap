# Rendered by .github/workflows/release.yml in pierre-borckmans/clove.
# Edit packaging/homebrew/clove.rb.in there, not this file.
class Clove < Formula
  desc "Copy-on-write git worktrees with dependencies already installed"
  homepage "https://github.com/pierre-borckmans/clove"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.32/clove-v0.1.32-aarch64-apple-darwin.tar.gz"
      sha256 "dbdb401807d8fd6fd82e502a2bdf7042be23411a2f45227eebabd7e63dd7be2f"
    end
    on_intel do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.32/clove-v0.1.32-x86_64-apple-darwin.tar.gz"
      sha256 "3f9b6e6e9352e5bdb087c930af49138679c6fada96c9b3e8847519cbecea219c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.32/clove-v0.1.32-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ce57d07ddf5bc0d14efb47150311840a858d19aaa464004ca33e32ec9a986af3"
    end
    on_intel do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.32/clove-v0.1.32-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e55d83d1dc86e4b8e5b20a7e4e00fd5db6b0522a941ea42f53f8a27e4554769e"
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
