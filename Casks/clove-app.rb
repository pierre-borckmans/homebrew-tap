# Rendered by .github/workflows/release.yml in pierre-borckmans/clove.
# Edit packaging/homebrew/clove-app.rb.in there, not this file.
cask "clove-app" do
  arch arm: "aarch64", intel: "x86_64"

  sha256 arm:          "c61970b8a5ca5b25209f8ff839e4365cbae34e19a8944c26b6d3827383b9d3c8",
         intel:        "c61970b8a5ca5b25209f8ff839e4365cbae34e19a8944c26b6d3827383b9d3c8",
         arm64_linux:  "76cb51cba907004014b273edcbbcc33cd381f4e73488bbd6f846591f3e92aab3",
         x86_64_linux: "94cfa3fd43cfeb0b7c376b9b1e848549557d857a0fb89f15ec51dc01159e9827"

  on_macos do
    version "0.1.61"

    url "https://github.com/pierre-borckmans/clove/releases/download/v#{version}/clove-app-v#{version}-universal.dmg"

    depends_on macos: :ventura

    app "clove.app"

    # Clones and golden images live in ~/.clove and the repos' clone folders;
    # removing the app never touches them.
    zap trash: [
      "~/Library/Application Support/dev.clove.desktop",
      "~/Library/Caches/dev.clove.desktop",
      "~/Library/Preferences/dev.clove.desktop.plist",
      "~/Library/WebKit/dev.clove.desktop",
    ]
  end
  on_linux do
    # Behind macOS when a release's Linux build failed: the last one that built.
    version "0.1.61"

    url "https://github.com/pierre-borckmans/clove/releases/download/v#{version}/clove-app-v#{version}-#{arch}.AppImage"

    app_image "clove-app-v#{version}-#{arch}.AppImage", target: "clove.AppImage"

    zap trash: [
      "~/.cache/dev.clove.desktop",
      "~/.config/dev.clove.desktop",
      "~/.local/share/dev.clove.desktop",
    ]

    caveats <<~EOS
      Running the AppImage requires FUSE 2 on the host (`sudo apt install libfuse2`
      on Ubuntu/Debian, `fuse`/`fuse-libs` on Fedora/Arch), or set
      APPIMAGE_EXTRACT_AND_RUN=1 to run without FUSE.

      clove also requires `btrfs-progs` from your distribution.

      On vanilla GNOME, the AppIndicator extension is needed to display the
      tray icon (re-launching from the app launcher still restores the window).
    EOS
  end

  name "clove"
  desc "Desktop app for clove, copy-on-write git worktrees"
  homepage "https://github.com/pierre-borckmans/clove"

  # The background service and agent hooks run the CLI.
  depends_on formula: "pierre-borckmans/tap/clove"
end
