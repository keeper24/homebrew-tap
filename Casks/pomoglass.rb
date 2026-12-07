cask "pomoglass" do
  version "1.0.0"
  sha256 "6bc4fc0d30964f88c48d256eeb93a5f0b6406c73a55ca5efe90242d6223f67aa"

  url "https://github.com/keeper24/pomoglass/releases/download/v#{version}/PomoGlass-#{version}.zip"
  name "PomoGlass"
  desc "Pomodoro timer for the menu bar, made of Liquid Glass"
  homepage "https://github.com/keeper24/pomoglass"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :tahoe"

  app "PomoGlass.app"

  # The app is signed ad hoc, not notarized: drop the quarantine flag so it opens
  # without the "cannot be verified" dialog.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/PomoGlass.app"]
  end

  uninstall quit: "io.github.keeper24.pomoglass"

  zap trash: "~/Library/Preferences/io.github.keeper24.pomoglass.plist"
end
