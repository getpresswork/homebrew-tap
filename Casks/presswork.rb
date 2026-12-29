cask "presswork" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin.dmg", linux: "unknown-linux-gnu.AppImage"

  version "1.0.0-alpha.1"
  sha256 arm:          "760ce2807fd9d78092e4ac9dbe06e77362fb89b718883b64b3d6faf658fda0b5",
         intel:        "edcb49fb6d961076b626a516d016f0cd399f85fd959fe4359c8f7e466b636b07",
         arm64_linux:  "962303dde472fc31ea890194a37062660d3055ebc9c1ca11a8ed8bbc16a7d5c5",
         x86_64_linux: "f397fa77ede26641de6bd9281be79fc4132ab710ced9fc479960fceba65364a6"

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
