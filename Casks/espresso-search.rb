cask "espresso-search" do
  version "0.3.0"
  sha256 "c4e7ac83323c45448729db34ed130a58eb1918c0c2aafdcdf3b3bc219a772179"

  url "https://updates.espressoformac.com/Espresso-#{version}.dmg"
  name "Espresso"
  desc "Instant file search for every disk, including disconnected ones"
  homepage "https://espressoformac.com/"

  livecheck do
    url "https://espressoformac.com/api/latest"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Espresso.app"
  binary "#{appdir}/Espresso.app/Contents/Helpers/espresso"

  zap trash: [
    "~/Library/Application Support/Espresso",
    "~/Library/Caches/app.espresso.Espresso",
    "~/Library/HTTPStorages/app.espresso.Espresso",
    "~/Library/Preferences/app.espresso.Espresso.plist",
    "~/Library/Saved Application State/app.espresso.Espresso.savedState",
  ]
end
