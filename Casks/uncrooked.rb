cask "uncrooked" do
  version "1.0,517909"
  sha256 "2293e379210395f8611dfe130e8f03b5ad76ab8332e05a6e47e12ede82ee933d"

  url "https://uncrooked.app/updates/Uncrooked-#{version.csv.first}-#{version.csv.second}.zip"
  name "Uncrooked"
  desc "Point at what is wrong in the page you are building and say it"
  homepage "https://uncrooked.app/"

  livecheck do
    skip "The app keeps itself up to date"
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Uncrooked.app"

  uninstall quit: "com.meridian15.uncrooked"

  zap trash: [
    "~/Library/Application Support/Uncrooked",
    "~/Library/Caches/com.meridian15.uncrooked",
    "~/Library/HTTPStorages/com.meridian15.uncrooked",
    "~/Library/Preferences/com.meridian15.uncrooked.plist",
    "~/Library/Saved Application State/com.meridian15.uncrooked.savedState",
  ]

  caveats <<~EOS
    To begin:  open "#{appdir}/Uncrooked.app"
    10 recordings are free, then it is US$15 a month or US$99 a year.

    It joins Claude Code, Codex and Cursor when you say so. To take it out of them
    again, choose "Take everything out" in its menu before you uninstall it.
  EOS
end
