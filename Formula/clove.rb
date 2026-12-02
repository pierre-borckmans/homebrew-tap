# Rendered by .github/workflows/release.yml in pierre-borckmans/clove.
# Edit packaging/homebrew/clove.rb.in there, not this file.
class Clove < Formula
  desc "Copy-on-write git worktrees with dependencies already installed"
  homepage "https://github.com/pierre-borckmans/clove"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.44/clove-v0.1.44-aarch64-apple-darwin.tar.gz"
      sha256 "09fb59b9639501cca8a1d9ce4f7304cfc2aad80196aa626e542e9ab8fc6dfb7e"
    end
    on_intel do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.44/clove-v0.1.44-x86_64-apple-darwin.tar.gz"
      sha256 "4a1a3165aded2e9cfd5b4a7c5e06cfc928a7430d36abdf10aa9debd9ab0d510e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.44/clove-v0.1.44-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d6ee5d05c93c84d08d21dbfec560f93c11e6f3785f7ee67d55a6fc45136f655c"
    end
    on_intel do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.44/clove-v0.1.44-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8f46665582d2e80fa3febdf3b0325169460fc3d9aa4a26e45a09c7f9b494b503"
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
