# Rendered by .github/workflows/release.yml in pierre-borckmans/clove.
# Edit packaging/homebrew/clove.rb.in there, not this file.
class Clove < Formula
  desc "Copy-on-write git worktrees with dependencies already installed"
  homepage "https://github.com/pierre-borckmans/clove"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.42/clove-v0.1.42-aarch64-apple-darwin.tar.gz"
      sha256 "6c9e6560062b3f433c8f3abec9ec9fd664756f7a016622b68fda3cbad40400ce"
    end
    on_intel do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.42/clove-v0.1.42-x86_64-apple-darwin.tar.gz"
      sha256 "36e88eafa248f32cf8641a5792b46a53d420056ad6e21f0853b94b76355b1e38"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.42/clove-v0.1.42-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "00992fdabc4b8c9f3d0463f4633bd1365e48fffdce2631c0c9739357b93ff777"
    end
    on_intel do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.42/clove-v0.1.42-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a95309c618c4beadd5f74a41c0c6e2c62e71c425a59e06177cf162ca3b9d2139"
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
