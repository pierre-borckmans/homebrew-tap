# Rendered by .github/workflows/release.yml in pierre-borckmans/clove.
# Edit packaging/homebrew/clove.rb.in there, not this file.
class Clove < Formula
  desc "Copy-on-write git worktrees with dependencies already installed"
  homepage "https://github.com/pierre-borckmans/clove"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.43/clove-v0.1.43-aarch64-apple-darwin.tar.gz"
      sha256 "31a0f79e98c39c501b6095985bdf15049a802f0bf4f5ed68523c2e7c4a1071c1"
    end
    on_intel do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.43/clove-v0.1.43-x86_64-apple-darwin.tar.gz"
      sha256 "465f0e673239ec165d57d6989984e3c368e2030c79690937573eba57fd4baef7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.43/clove-v0.1.43-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f0e27a8ac4aa8692a0b54f26558a395475124f1e4cfe426dd3fed04512c2fc37"
    end
    on_intel do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.43/clove-v0.1.43-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a6210d7a7dd5aa4288aa9437b425ab396995e55b0fa0dd59e5b343a4eec8a9ca"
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
