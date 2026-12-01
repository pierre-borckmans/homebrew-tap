# Rendered by .github/workflows/release.yml in pierre-borckmans/clove.
# Edit packaging/homebrew/clove.rb.in there, not this file.
class Clove < Formula
  desc "Copy-on-write git worktrees with dependencies already installed"
  homepage "https://github.com/pierre-borckmans/clove"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.39/clove-v0.1.39-aarch64-apple-darwin.tar.gz"
      sha256 "a21e16ce7448368501c94244e2dd18717712b83540e5788e3a040dd6a9c2664c"
    end
    on_intel do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.39/clove-v0.1.39-x86_64-apple-darwin.tar.gz"
      sha256 "d2e019ecd7bab752ee65de2c0e714f9d245a754024d8fb83e696c1be82ea89e8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.39/clove-v0.1.39-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5fcceae031b82f11f42f20ce100cb0255e2ea6f0e3075c7d0fd9e37b418dd9d7"
    end
    on_intel do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.39/clove-v0.1.39-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e3c9a135f0ae50370027cdfe511ac6e35987492684fa953b168cc27f67928460"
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
