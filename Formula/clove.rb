# Rendered by .github/workflows/release.yml in pierre-borckmans/clove.
# Edit packaging/homebrew/clove.rb.in there, not this file.
class Clove < Formula
  desc "Copy-on-write git worktrees with dependencies already installed"
  homepage "https://github.com/pierre-borckmans/clove"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.56/clove-v0.1.56-aarch64-apple-darwin.tar.gz"
      sha256 "57cd054c0e87a6700f0edce75fa40288e6f6c2bde941ece6b9a29af4fc6af7fb"
    end
    on_intel do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.56/clove-v0.1.56-x86_64-apple-darwin.tar.gz"
      sha256 "5f7fefc60aa596840a457140ac21f5547cb819f409441b01a434e597aba38d74"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.56/clove-v0.1.56-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "542ffe5bf41ec8dade6551ed889e2387d8c9d3302cd5d0d45198df12beab7f4a"
    end
    on_intel do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.56/clove-v0.1.56-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f7b42f36436bd037af493ea6174c4058055f588b19b82d37780d22612ae1b3fc"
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
