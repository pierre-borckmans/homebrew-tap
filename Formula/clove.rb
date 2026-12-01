# Rendered by .github/workflows/release.yml in pierre-borckmans/clove.
# Edit packaging/homebrew/clove.rb.in there, not this file.
class Clove < Formula
  desc "Copy-on-write git worktrees with dependencies already installed"
  homepage "https://github.com/pierre-borckmans/clove"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.38/clove-v0.1.38-aarch64-apple-darwin.tar.gz"
      sha256 "2643d116a2fd9a2eff200e80a5cad60d80c4bdb6a7e8775298048e5970388fd6"
    end
    on_intel do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.38/clove-v0.1.38-x86_64-apple-darwin.tar.gz"
      sha256 "0d41d2c4f87e58adceea774e2b278136657833272f46a2e4c6525a9153254e2c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.38/clove-v0.1.38-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b2969b5d664bd79e1d024982f5d512b969808918c75a7843b78b4ef985bd9eae"
    end
    on_intel do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.38/clove-v0.1.38-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f23ff8fc4b921b8377d79c0c96531dcd99435189d952f6682eba39df6f863a80"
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
