# Rendered by .github/workflows/release.yml in pierre-borckmans/clove.
# Edit packaging/homebrew/clove.rb.in there, not this file.
class Clove < Formula
  desc "Copy-on-write git worktrees with dependencies already installed"
  homepage "https://github.com/pierre-borckmans/clove"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.34/clove-v0.1.34-aarch64-apple-darwin.tar.gz"
      sha256 "cd5c0d9641c179652a3c5180aae114eae56d457e3035561eaafe41ea60991c35"
    end
    on_intel do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.34/clove-v0.1.34-x86_64-apple-darwin.tar.gz"
      sha256 "f1943dccdbebfb33ec63a9c523957a011032ae0668080169721c5aa0329519b7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.34/clove-v0.1.34-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "487efba91fe09730bbb3e6e98c7d53ae53e3991857580290c70d639b541a7582"
    end
    on_intel do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.34/clove-v0.1.34-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b4ed1085fb5771d1129829631e5c79f66bc45badf5c3afdab9410514b33e6012"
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
