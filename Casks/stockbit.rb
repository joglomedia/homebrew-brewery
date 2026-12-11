cask "stockbit" do
  version "2.12.0"
  sha256 "0a5d91060dace82ad8ebaa6979130d70daa355cd13f888cbe449d74382ae4cb1"

  url "https://sda-release-v2.stockbit.com/release/#{version}/macos/Stockbit.dmg",
      user_agent: :fake
  name "Stockbit"
  desc "Aplikasi untuk diskusi, analisis, dan investasi saham"
  homepage "https://stockbit.com/"

  livecheck do
    url "https://sda-updater.stockbit.com/macos?format=bundle", user_agent: :browser
    regex(%r{/release/(\d+(?:\.\d+)+)/macos/Stockbit\.dmg}i)
    strategy :header_match
  end

  auto_updates true
  depends_on :macos

  app "Stockbit.app"

  zap trash: [
    "~/Library/Application Support/Stockbit",
    "~/Library/Saved Application State/com.stockbit.desktop.savedState",
  ]
end
