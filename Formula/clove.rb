# Rendered by .github/workflows/release.yml in pierre-borckmans/clove.
# Edit packaging/homebrew/clove.rb.in there, not this file.
class Clove < Formula
  desc "Copy-on-write git worktrees with dependencies already installed"
  homepage "https://github.com/pierre-borckmans/clove"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.58/clove-v0.1.58-aarch64-apple-darwin.tar.gz"
      sha256 "0f8a0f0633172c58868abc316bacd9412212d9126d49845cdcf795522d67b57b"
    end
    on_intel do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.58/clove-v0.1.58-x86_64-apple-darwin.tar.gz"
      sha256 "d13472ce6bcfc94feab8c9c4bf694c6dde543575f3d46344b5ca3b958183d559"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.58/clove-v0.1.58-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "571932f071795d8f788dc84259a2fca569b8485b66729a7d811b8589b9b48772"
    end
    on_intel do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.58/clove-v0.1.58-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "dc0c7b7380ace25a028a6dcfba9c9c911ea14226af8cc88672f39ed2687286cc"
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
