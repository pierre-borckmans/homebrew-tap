# Rendered by .github/workflows/release.yml in pierre-borckmans/clove.
# Edit packaging/homebrew/clove.rb.in there, not this file.
class Clove < Formula
  desc "Copy-on-write git worktrees with dependencies already installed"
  homepage "https://github.com/pierre-borckmans/clove"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.64/clove-v0.1.64-aarch64-apple-darwin.tar.gz"
      sha256 "5bf4dc32a00a1b6a16eab7b1044044c5a0c2d709bf327782a48db4968b4ac20c"
    end
    on_intel do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.64/clove-v0.1.64-x86_64-apple-darwin.tar.gz"
      sha256 "b487d6e0c6adaca7621e9830d3ab1f4188e0efe6b58bb74c3233a23cf08a631e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.64/clove-v0.1.64-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e27c238319f60a79d46ac9bbd18d2c26d5927c4603e305c145a62c917aad17b1"
    end
    on_intel do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.64/clove-v0.1.64-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0861f5b17baa3362589004ca8e600ba87ae7a348112f5a4214ca4016a07e1ccf"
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
