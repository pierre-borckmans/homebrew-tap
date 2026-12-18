# Rendered by .github/workflows/release.yml in pierre-borckmans/clove.
# Edit packaging/homebrew/clove.rb.in there, not this file.
class Clove < Formula
  desc "Copy-on-write git worktrees with dependencies already installed"
  homepage "https://github.com/pierre-borckmans/clove"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.60/clove-v0.1.60-aarch64-apple-darwin.tar.gz"
      sha256 "1e3288488a1cc1416c8df7cd77ae931eba66c8f044c392aaff4c9facea3ad860"
    end
    on_intel do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.60/clove-v0.1.60-x86_64-apple-darwin.tar.gz"
      sha256 "de8082d428cbf07bf574a3204de52e32260529d92460cecb33be039dc8001fd8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.60/clove-v0.1.60-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "60f78041d9c442f9cfc6f26b01f72dab0a6cc58dd23c86f15e037194074bc572"
    end
    on_intel do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.60/clove-v0.1.60-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d51ecf4017b1aaf43779ae0762ef4f3f166a0ac4667ba67524e7e6fb9b5ae6cb"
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
