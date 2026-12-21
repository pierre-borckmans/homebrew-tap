# Rendered by .github/workflows/release.yml in pierre-borckmans/clove.
# Edit packaging/homebrew/clove.rb.in there, not this file.
class Clove < Formula
  desc "Copy-on-write git worktrees with dependencies already installed"
  homepage "https://github.com/pierre-borckmans/clove"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.63/clove-v0.1.63-aarch64-apple-darwin.tar.gz"
      sha256 "0caddd901218697260820d11e21d0dea40c96111663e0aa3edb6f6d33d7bac0e"
    end
    on_intel do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.63/clove-v0.1.63-x86_64-apple-darwin.tar.gz"
      sha256 "29473f714cdcebe8b740aff925429f97486c30aa51d2c4c575eb02a1eb5ec5d2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.63/clove-v0.1.63-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "20016e41b7a19bfddf1364a196a33b6098ed8878b9fccda7af42f8d3e43ae9ae"
    end
    on_intel do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.63/clove-v0.1.63-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "befbd59dd87908d853f3b1389b37a685e9e885849bc6fe0975a5a6759e009910"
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
