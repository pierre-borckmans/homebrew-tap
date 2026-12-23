# Rendered by .github/workflows/release.yml in pierre-borckmans/clove.
# Edit packaging/homebrew/clove.rb.in there, not this file.
class Clove < Formula
  desc "Copy-on-write git worktrees with dependencies already installed"
  homepage "https://github.com/pierre-borckmans/clove"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.66/clove-v0.1.66-aarch64-apple-darwin.tar.gz"
      sha256 "319efa281c767a825088c736252f8982d26bd8a1c3dbabf509ebe9d8df818a49"
    end
    on_intel do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.66/clove-v0.1.66-x86_64-apple-darwin.tar.gz"
      sha256 "dadb94f2409428c8aa9a4fc62cc70c792ad17e3414279ecd565b5069beefac6d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.66/clove-v0.1.66-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8aea7965b2e22ee125ca0da9b87b131440d1d5029443e3732f20ad2d08112803"
    end
    on_intel do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.66/clove-v0.1.66-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e3aaba8502458db0ab0271a631ce3b9f468252ff273fa5e83cb84eb942bce63f"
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
