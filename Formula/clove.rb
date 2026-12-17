# Rendered by .github/workflows/release.yml in pierre-borckmans/clove.
# Edit packaging/homebrew/clove.rb.in there, not this file.
class Clove < Formula
  desc "Copy-on-write git worktrees with dependencies already installed"
  homepage "https://github.com/pierre-borckmans/clove"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.59/clove-v0.1.59-aarch64-apple-darwin.tar.gz"
      sha256 "d84014efebe566c0ee70dbaaba46947e876732b7a475b0d28fd9e21cd58623ae"
    end
    on_intel do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.59/clove-v0.1.59-x86_64-apple-darwin.tar.gz"
      sha256 "0fbca82bfb257e20829ceb743f2f002eb213543f1b8e3610d9603081d7b6e5b7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.59/clove-v0.1.59-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "08834e76eddd4903d8e59a17f32c31435371ee36d0df65b8f9bb3ddd4161a0d0"
    end
    on_intel do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.59/clove-v0.1.59-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "46acd958b9ebd3951176a24208c21e863c6f77fe90bb65377cc63f90671d677b"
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
