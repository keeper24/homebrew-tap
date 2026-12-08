cask "pomoglass" do
  version "1.0.3"
  sha256 "615e024a02f8dc6a6b33ca3ad88a797721dab9b45423c83979ce184a715eace0"

  url "https://github.com/keeper24/pomoglass/releases/download/v#{version}/PomoGlass-#{version}.zip"
  name "PomoGlass"
  desc "Pomodoro timer for the menu bar, made of Liquid Glass"
  homepage "https://github.com/keeper24/pomoglass"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :tahoe

  app "PomoGlass.app"

  # The app is signed ad hoc, not notarized: drop the quarantine flag so it opens
  # without the "cannot be verified" dialog.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/PomoGlass.app"]
  end

  uninstall quit: "io.github.keeper24.pomoglass"

  zap trash: "~/Library/Preferences/io.github.keeper24.pomoglass.plist"
end
