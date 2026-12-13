# Rendered by .github/workflows/release.yml in pierre-borckmans/clove.
# Edit packaging/homebrew/clove.rb.in there, not this file.
class Clove < Formula
  desc "Copy-on-write git worktrees with dependencies already installed"
  homepage "https://github.com/pierre-borckmans/clove"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.48/clove-v0.1.48-aarch64-apple-darwin.tar.gz"
      sha256 "6e0df63935dca5b806348f95387b73789c966237324626e61d435d629e69db1d"
    end
    on_intel do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.48/clove-v0.1.48-x86_64-apple-darwin.tar.gz"
      sha256 "39339a0c302a119c1e2e71bba701090114debeb2cf475f6f715650642f63e5b6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.48/clove-v0.1.48-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "fa0dc041434d5fa054ad15f892993de7019c23acacba98f0309f0d9d693a0924"
    end
    on_intel do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.48/clove-v0.1.48-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ef7457d568077eea93acaa6ead960b91d3e1fca019d36b828378adf40d06419f"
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
