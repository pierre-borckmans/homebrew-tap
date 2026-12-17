# Rendered by .github/workflows/release.yml in pierre-borckmans/clove.
# Edit packaging/homebrew/clove.rb.in there, not this file.
class Clove < Formula
  desc "Copy-on-write git worktrees with dependencies already installed"
  homepage "https://github.com/pierre-borckmans/clove"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.57/clove-v0.1.57-aarch64-apple-darwin.tar.gz"
      sha256 "ed44d1d5232e3b6409f12316e4a13986f646458c0d80a84bf1ac3eb1e52c5db3"
    end
    on_intel do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.57/clove-v0.1.57-x86_64-apple-darwin.tar.gz"
      sha256 "3cdd1c9ac5c9b8a3a528afc28253a2b642747016fbba2c236d57741d9064b30d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.57/clove-v0.1.57-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0a442d3bccf6e10a0064eecb24f488f9ec3b5133c4682656f189a80eaa60af48"
    end
    on_intel do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.57/clove-v0.1.57-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fbe9268ab5a17a973c7545805d552b27868e795caa6adadf4b51cdcc9c245441"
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
