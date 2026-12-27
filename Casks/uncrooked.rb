cask "uncrooked" do
  version "1.0.3,519646"
  sha256 "c1580bf4d47cbf7c8ca132fe7e7570799f4d20f91176456d717e3f6df175a73c"

  url "https://uncrooked.app/updates/Uncrooked-#{version.csv.first}-#{version.csv.second}.zip"
  name "Uncrooked"
  desc "Point at what is wrong in the page you are building and say it"
  homepage "https://uncrooked.app/"

  livecheck do
    url "https://uncrooked.app/updates/latest.json"
    strategy :json do |json|
      file = JSON.parse(json["payload"].unpack1("m"))["file"]
      match = file.match(/-(\d+(?:\.\d+)+)-(\d+)\.zip\z/)
      next if match.blank?

      "#{match[1]},#{match[2]}"
    end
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

    It joins Claude Code, Codex, OpenCode 2, Pi and Cursor when you say so. To take
    it out of them again, choose "Take everything out" in its menu before you uninstall it.
  EOS
end
