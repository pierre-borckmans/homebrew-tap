# Rendered by .github/workflows/release.yml in pierre-borckmans/clove.
# Edit packaging/homebrew/clove.rb.in there, not this file.
class Clove < Formula
  desc "Copy-on-write git worktrees with dependencies already installed"
  homepage "https://github.com/pierre-borckmans/clove"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.51/clove-v0.1.51-aarch64-apple-darwin.tar.gz"
      sha256 "471bca1c160e85ef8410ddff1c028337a83e75cd294218fb2943d7455a53cf2f"
    end
    on_intel do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.51/clove-v0.1.51-x86_64-apple-darwin.tar.gz"
      sha256 "b2917f33562417f54adf8756a3cbda26607e998ba88a74aeb89a595dd08dc810"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.51/clove-v0.1.51-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "26fe6cba5559cd1719a49f17511a29566d3613364d1de0c7efe6267d32884daa"
    end
    on_intel do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.51/clove-v0.1.51-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a785befb594983d736ecabffa52f3a50c60e91a038910298287c85dc0434aef8"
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
