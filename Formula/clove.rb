# Rendered by .github/workflows/release.yml in pierre-borckmans/clove.
# Edit packaging/homebrew/clove.rb.in there, not this file.
class Clove < Formula
  desc "Copy-on-write git worktrees with dependencies already installed"
  homepage "https://github.com/pierre-borckmans/clove"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.46/clove-v0.1.46-aarch64-apple-darwin.tar.gz"
      sha256 "887a4862386fe422f8e0d86c66adfaaf5762437d7aa81595dd07e91c8d9abab1"
    end
    on_intel do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.46/clove-v0.1.46-x86_64-apple-darwin.tar.gz"
      sha256 "d3378519a84c0df9cb78e6caed6258583729619488530bbab27da3e34793d667"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.46/clove-v0.1.46-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "187780bfdc7c0658c2d19423c4dda63ab52ee637814c112d5397dcae61cb33ca"
    end
    on_intel do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.46/clove-v0.1.46-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "867b5fa04f54a62d7f7f99387901443dcd115dee2b5b8e8a6301c7ce24ee57b3"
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
