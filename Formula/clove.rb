# Rendered by .github/workflows/release.yml in pierre-borckmans/clove.
# Edit packaging/homebrew/clove.rb.in there, not this file.
class Clove < Formula
  desc "Copy-on-write git worktrees with dependencies already installed"
  homepage "https://github.com/pierre-borckmans/clove"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.54/clove-v0.1.54-aarch64-apple-darwin.tar.gz"
      sha256 "31bde71da76f971f499f2378f953da4278636413092b26039b03f1884cead81b"
    end
    on_intel do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.54/clove-v0.1.54-x86_64-apple-darwin.tar.gz"
      sha256 "90ad81cf85cd9859f1fc65d5ef4473473bece6d35d20d00950679f444dc1eebc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.54/clove-v0.1.54-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "fbc7a68495a9551b888ad77f6f6efe6fc7918c623dac6a9550db22b86dc1b134"
    end
    on_intel do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.54/clove-v0.1.54-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "439077bed78f01e67735f5f37b7b296d5a1649bbb2226956a0158a57035f0f5e"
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
