cask "regents-cloak" do
  version "0.6.3,357"
  sha256 "6c2446970be80ed370e99d2a21fb13ff26c2b81d588ede629033a9ee79a30490"

  url "https://github.com/regents-ai/cloak/releases/download/#{version.csv.first}-#{version.csv.second}/Regents-Cloak-#{version.csv.first}-#{version.csv.second}.dmg",
      verified: "github.com/regents-ai/cloak/"
  name "Regents Cloak"
  desc "Private local and cloud AI menu bar app with CloakDoor secret redaction"
  homepage "https://regents.sh/cloak"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+)-(\d+)$/i)
    strategy :github_latest do |json, regex|
      match = json["tag_name"]&.match(regex)
      next if match.blank?

      "#{match[1]},#{match[2]}"
    end
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :tahoe"

  app "Cloak.app"
  binary "#{appdir}/Cloak.app/Contents/MacOS/cloak"

  zap trash: [
    "~/Library/Application Support/Regents Cloak",
    "~/Library/Caches/sh.regents.cloak",
    "~/Library/Preferences/sh.regents.cloak.plist",
  ]
end
