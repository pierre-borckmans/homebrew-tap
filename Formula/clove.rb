# Rendered by .github/workflows/release.yml in pierre-borckmans/clove.
# Edit packaging/homebrew/clove.rb.in there, not this file.
class Clove < Formula
  desc "Copy-on-write git worktrees with dependencies already installed"
  homepage "https://github.com/pierre-borckmans/clove"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.70/clove-v0.1.70-aarch64-apple-darwin.tar.gz"
      sha256 "0f6226c749c2ef5aea876fc9041d316b4d0918b0c092847fbe66c41603e44e02"
    end
    on_intel do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.70/clove-v0.1.70-x86_64-apple-darwin.tar.gz"
      sha256 "26934e4d7e3d0433322cbc45d47643c82511f63fc03497eb732b3d187d31c9e6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.70/clove-v0.1.70-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "13f9edeb4dd8dd0d60c0e0e3eb651af81c3bbb0972c140f24a30904710b59726"
    end
    on_intel do
      url "https://github.com/pierre-borckmans/clove/releases/download/v0.1.70/clove-v0.1.70-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c6ee91e04e6a97291a8e1fbd133846cea8075d095f2f249cef1d12b5c1cf8d8f"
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
