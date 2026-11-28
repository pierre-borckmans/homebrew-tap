# Rendered by .github/workflows/release.yml in pierre-borckmans/clove.
# Edit packaging/homebrew/clove.rb.in there, not this file.
class Clove < Formula
  desc "Copy-on-write git worktrees with dependencies already installed"
  homepage "https://github.com/pierre-borckmans/clove"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.33/clove-v0.1.33-aarch64-apple-darwin.tar.gz"
      sha256 "a1a652b907d9f4c7ddfc126563d7acf46fd1fe20b35ad84b2d7bfdeba34952d3"
    end
    on_intel do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.33/clove-v0.1.33-x86_64-apple-darwin.tar.gz"
      sha256 "f883cc9bdcdeb92465ccac418527eff06624bfaa6198c57e4173d3eeb4fd0abf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.33/clove-v0.1.33-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b7dda76a58c4ec778d76a51e583ce4e31b0ba33e399a7c1b59066b0212a5a207"
    end
    on_intel do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.33/clove-v0.1.33-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2f2cf2644fc8f781847cacf9215430161aa36cf5520e21dc0363a97aebe8ed3f"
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
