cask "revision" do
  version "0.6.0"

  on_macos do
    on_arm do
      sha256 "ef10d1eddc57172f51982f5801b941b44be3d766123a22abd2225d6f48576642"
      url "https://homebrew-tap.maphical.dev/revision/#{version}/revision-#{version}-mac-arm64.dmg?v=fdfed0a"
    end
    on_intel do
      sha256 "d8116f11cf5c30ee01e3fb666bca3e563973a7c31a4626aa8aa33c76455e4144"
      url "https://homebrew-tap.maphical.dev/revision/#{version}/revision-#{version}-mac-x64.dmg?v=fdfed0a"
    end

    depends_on macos: :ventura

    app "revision.app"
  end
  on_linux do
    sha256 "71b9c60d7f922d64f2bc6382bce5e15f875f5ece43a0b061ebe4878a3e4e5c4d"

    url "https://homebrew-tap.maphical.dev/revision/#{version}/revision-#{version}-linux-x86_64.AppImage?v=fdfed0a"

    depends_on arch: :x86_64

    app_image "revision-#{version}-linux-x86_64.AppImage", target: "revision.AppImage"
  end

  name "revision"
  desc "Browse local Git branches, commit history, and side-by-side diffs"
  homepage "https://github.com/MaphicalYng/revision"

  livecheck do
    url "https://github.com/MaphicalYng/revision/releases"
    strategy :github_latest
  end

  depends_on formula: "git"

  caveats do
    <<~EOS
      revision is unsigned and not notarized. If macOS prevents it from opening
      and you trust this release, remove its quarantine attribute with:
        xattr -dr com.apple.quarantine "#{appdir}/revision.app"
    EOS
  end
end
