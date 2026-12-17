# Rendered by .github/workflows/release.yml in pierre-borckmans/clove.
# Edit packaging/homebrew/clove.rb.in there, not this file.
class Clove < Formula
  desc "Copy-on-write git worktrees with dependencies already installed"
  homepage "https://github.com/pierre-borckmans/clove"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.55/clove-v0.1.55-aarch64-apple-darwin.tar.gz"
      sha256 "1257241095a0f8295d01b2f88c9df3e58c761317a06bd2d46b37826767799e8e"
    end
    on_intel do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.55/clove-v0.1.55-x86_64-apple-darwin.tar.gz"
      sha256 "f276be8b9ee461802903c8daac5c22532dabfc754f7d50333f9a06f7fc43de40"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.55/clove-v0.1.55-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "cef53bd0d0ddd88b3f58352cd64b7c953cba7027c65d409e6cbd42bad34aae1f"
    end
    on_intel do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.55/clove-v0.1.55-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2d9d0482c09b07566fb9c703bd9e1e390ca3d4fcfad6cd927f4357bcb9f5c4b0"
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
