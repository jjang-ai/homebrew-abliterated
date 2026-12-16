# frozen_string_literal: true

cask "abliterated-tools" do
  version "0.1.0"
  sha256 "828f1be394a493e323168fd1c23aac7b82f6cac3ffdaf033906a76241a45750e"

  url "https://abliterated.tools/downloads/abliterated.tools-#{version}-arm64.dmg"
  name "abliterated.tools"
  desc "Agent-first security engineering, smart-contract audit, and autonomous harness IDE"
  homepage "https://abliterated.tools"

  livecheck do
    url "https://abliterated.tools/version.json"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on macos: ">= :monterey"
  depends_on arch: :arm64

  app "abliterated.tools.app"

  zap trash: [
    "~/Library/Application Support/abliterated.tools",
    "~/Library/Application Support/tools.abliterated.desktop",
    "~/Library/Caches/tools.abliterated.desktop",
    "~/Library/Preferences/tools.abliterated.desktop.plist",
    "~/Library/Saved Application State/tools.abliterated.desktop.savedState",
  ]
end
