# Rendered by .github/workflows/release.yml in pierre-borckmans/clove.
# Edit packaging/homebrew/clove.rb.in there, not this file.
class Clove < Formula
  desc "Copy-on-write git worktrees with dependencies already installed"
  homepage "https://github.com/pierre-borckmans/clove"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.37/clove-v0.1.37-aarch64-apple-darwin.tar.gz"
      sha256 "2a45957cd72df5e2f7dd85c819f582d195ec54a5e01b221d08221699262dc66b"
    end
    on_intel do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.37/clove-v0.1.37-x86_64-apple-darwin.tar.gz"
      sha256 "b149b5a680ed80173c559d4985451005f7bc4b86f8d88960fbf14e85d994eacb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.37/clove-v0.1.37-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "cceacb3ffafdf41aacb0d43c30c78ff4ad0aa65315612d813dd9f8cfd2ff96e9"
    end
    on_intel do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.37/clove-v0.1.37-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "12a932950dda5437ed9316691eba540edbc7135964c9c476cd45de5c54d2a662"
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
