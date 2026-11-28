# Rendered by .github/workflows/release.yml in pierre-borckmans/clove.
# Edit packaging/homebrew/clove.rb.in there, not this file.
class Clove < Formula
  desc "Copy-on-write git worktrees with dependencies already installed"
  homepage "https://github.com/pierre-borckmans/clove"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.31/clove-v0.1.31-aarch64-apple-darwin.tar.gz"
      sha256 "ece2b0397bfbe833f72fef104df3111215728f767990cd5cfea11a90984ca2c0"
    end
    on_intel do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.31/clove-v0.1.31-x86_64-apple-darwin.tar.gz"
      sha256 "cc8bef33b74365f4cc58c0209e4514cdd8320e4641403307af7f1d3bf3743b6c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.31/clove-v0.1.31-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "313b68cec7d77427b7ccd42701cac5d640f2a6861ca29a40a66b6eb4a66e55e2"
    end
    on_intel do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.31/clove-v0.1.31-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "96a1a5a0ae81f25e53856e6ad05e5ee429594dba9eb4241a55de588fc0725534"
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
