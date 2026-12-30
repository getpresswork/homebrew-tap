cask "presswork" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin.dmg", linux: "unknown-linux-gnu.AppImage"

  version "1.0.0-alpha.4"
  sha256 arm:          "0f68fc869a6d302e97cdb5a9b16d83e8d0a9dc2e3ca58ba440ac38c3a12adea3",
         intel:        "39887ff3a9943c82da83abb0a0983b69aa313dd5f919bf2a28d559137fe181ac",
         arm64_linux:  "3823f75d6a2eac0eed12b0c164a13375f94924e4d0b97191842c2d704764526f",
         x86_64_linux: "3c4813e6b9a58b63c9652e04431f7b40bbb58e8b19b687bf8d0068eda7a7384c"

  on_macos do
    depends_on macos: :ventura

    app "Presswork.app"

    zap trash: [
      "~/Library/Application Support/io.github.getpresswork.Presswork",
      "~/Library/Caches/io.github.getpresswork.Presswork",
    ]

    caveats <<~EOS
      Presswork has no Apple signature yet, so macOS stops its first start.
      To start it, open System Settings > Privacy & Security, and select Open Anyway.
    EOS
  end
  on_linux do
    app_image "presswork-v#{version}-#{arch}-#{os}", target: "Presswork.AppImage"

    zap trash: [
      "~/.cache/presswork",
      "~/.config/presswork",
      "~/.local/share/presswork",
    ]
  end

  url "https://github.com/getpresswork/presswork/releases/download/v#{version}/presswork-v#{version}-#{arch}-#{os}"
  name "Presswork"
  desc "Write, typeset, and publish books with Typst"
  homepage "https://getpresswork.github.io/presswork/"

  livecheck do
    skip "A workflow of this tap writes each new release"
  end
end
