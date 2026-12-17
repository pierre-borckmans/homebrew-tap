# Rendered by .github/workflows/release.yml in pierre-borckmans/clove.
# Edit packaging/homebrew/clove-app.rb.in there, not this file.
cask "clove-app" do
  arch arm: "aarch64", intel: "x86_64"

  sha256 arm:          "726d41078fba104ce8477be5a2ff47389399624bb29a98243730ef6a727ca230",
         intel:        "726d41078fba104ce8477be5a2ff47389399624bb29a98243730ef6a727ca230",
         arm64_linux:  "4e5fd5ac00bfd99a972a06e25e0ade73e8ec64eea8642250921568c49f7c902e",
         x86_64_linux: "d5ff8b3135ca6996a16e081a5095a45549295051efe9290b38dcf8a21be3f73b"

  on_macos do
    version "0.1.57"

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
    version "0.1.57"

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
