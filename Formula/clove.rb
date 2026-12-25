# Rendered by .github/workflows/release.yml in pierre-borckmans/clove.
# Edit packaging/homebrew/clove.rb.in there, not this file.
class Clove < Formula
  desc "Copy-on-write git worktrees with dependencies already installed"
  homepage "https://github.com/pierre-borckmans/clove"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.68/clove-v0.1.68-aarch64-apple-darwin.tar.gz"
      sha256 "cc14c212c652e523298b69366bdc8986654553e313e738ab77b8d0e71517ec7f"
    end
    on_intel do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.68/clove-v0.1.68-x86_64-apple-darwin.tar.gz"
      sha256 "b4303fae2bf68eb9125ddaec4e1b50db1faa7aaae45f92ab284c4bf936f828b8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.68/clove-v0.1.68-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f3c95d12af132b2a7eea058f745885f4c2fe476c856550f3a18eabe028e34076"
    end
    on_intel do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.68/clove-v0.1.68-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7ab379b257fe774bc9eb6f244a8514025e773fe9f2560c32d102b58a9ed93a6c"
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
