# Rendered by .github/workflows/release.yml in pierre-borckmans/clove.
# Edit packaging/homebrew/clove.rb.in there, not this file.
class Clove < Formula
  desc "Copy-on-write git worktrees with dependencies already installed"
  homepage "https://github.com/pierre-borckmans/clove"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.53/clove-v0.1.53-aarch64-apple-darwin.tar.gz"
      sha256 "6372ad8a3016e0d1059c8b30dd3f1023f7d35585095e404d5fd9d075c2ca0c21"
    end
    on_intel do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.53/clove-v0.1.53-x86_64-apple-darwin.tar.gz"
      sha256 "e6a48eae5091cf5590925cef1192402b94bf83e843763679efba2815f4c2f4b7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.53/clove-v0.1.53-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "90ac04848d1aa9e011bb631ebd9d62a7ce1ca2d6b1b309e8bc9e42754bd8c2a8"
    end
    on_intel do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.53/clove-v0.1.53-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4c37485268001f61cff1f648f9f1275d9ff54498cba58d1a767aabc831e8154a"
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
