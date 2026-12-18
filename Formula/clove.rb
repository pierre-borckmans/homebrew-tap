# Rendered by .github/workflows/release.yml in pierre-borckmans/clove.
# Edit packaging/homebrew/clove.rb.in there, not this file.
class Clove < Formula
  desc "Copy-on-write git worktrees with dependencies already installed"
  homepage "https://github.com/pierre-borckmans/clove"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.61/clove-v0.1.61-aarch64-apple-darwin.tar.gz"
      sha256 "23f6c61e48b31918d5c8d236e4ed667769d66b26be4674a9b1d82bb10b23a988"
    end
    on_intel do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.61/clove-v0.1.61-x86_64-apple-darwin.tar.gz"
      sha256 "d116968c15870ae2b61e8eba7b3acead7c29b9c1e48bc5419364b9f70998514b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.61/clove-v0.1.61-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1bc67ca0c686be231c8a0995dabe97a0154d93f5aab6db5c252ef9b811ca4ddd"
    end
    on_intel do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.61/clove-v0.1.61-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8a717fe385c6e86e30f55074a27f07671b3db3552a34d40eebe61c782fe51444"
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
