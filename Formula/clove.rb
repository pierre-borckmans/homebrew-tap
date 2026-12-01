# Rendered by .github/workflows/release.yml in pierre-borckmans/clove.
# Edit packaging/homebrew/clove.rb.in there, not this file.
class Clove < Formula
  desc "Copy-on-write git worktrees with dependencies already installed"
  homepage "https://github.com/pierre-borckmans/clove"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.40/clove-v0.1.40-aarch64-apple-darwin.tar.gz"
      sha256 "cc4ed2d996670e506a9e4fa01eeb8837a8d83e39359ae03296c1c3e7f28e7f3a"
    end
    on_intel do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.40/clove-v0.1.40-x86_64-apple-darwin.tar.gz"
      sha256 "1d79d74b9920ce0a4eed161aac2df6bcafe03235091e993fec9728884606af2c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.40/clove-v0.1.40-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "73202dfe4e3a65fdeba57826922fe06aea882c6f27a0e448aa61adad1f77c983"
    end
    on_intel do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.40/clove-v0.1.40-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b8429034a06c22d392e96f7eaaa5091b20603328c8931771cdde4f611618f49c"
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
