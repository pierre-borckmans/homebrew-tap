# Rendered by .github/workflows/release.yml in pierre-borckmans/clove.
# Edit packaging/homebrew/clove-app.rb.in there, not this file.
cask "clove-app" do
  arch arm: "aarch64", intel: "x86_64"

  sha256 arm:          "3c04445732fe7bd43818ad8c8f85cff641ac12e73e4c2de5a644e4fc6d56439d",
         intel:        "3c04445732fe7bd43818ad8c8f85cff641ac12e73e4c2de5a644e4fc6d56439d",
         arm64_linux:  "877955e1f591aa8a48ce0676d64a628d38bdf1a60e737c61359f03475c8cb106",
         x86_64_linux: "f57952bf60ac7b42d458628b0e9f5fe7572ebdcdba2ba2e4992025b51a4eb8e8"

  on_macos do
    version "0.1.52"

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
    version "0.1.52"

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
