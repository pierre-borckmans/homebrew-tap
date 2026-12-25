# Rendered by .github/workflows/release.yml in pierre-borckmans/clove.
# Edit packaging/homebrew/clove.rb.in there, not this file.
class Clove < Formula
  desc "Copy-on-write git worktrees with dependencies already installed"
  homepage "https://github.com/pierre-borckmans/clove"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.67/clove-v0.1.67-aarch64-apple-darwin.tar.gz"
      sha256 "d9aec82399ec72fc7f2a6a82d540a8e4bb429bc8c2d632ad5c24412e856a083c"
    end
    on_intel do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.67/clove-v0.1.67-x86_64-apple-darwin.tar.gz"
      sha256 "6556dc75f21f7363139dedc223cd9af707e00ff10adb7cb24f1ee5c675cd2c96"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.67/clove-v0.1.67-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8f13ddf2447cbdcff0bbe2bbc967e94a797bcdf20c84aac702689c7ea15a98db"
    end
    on_intel do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.67/clove-v0.1.67-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ee08efc90cf2f2310b7a9afe3077d86be0e92941c6cd0824e9323bf3122f42f6"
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
