cask "presswork" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin.dmg", linux: "unknown-linux-gnu.AppImage"

  version "1.0.0-alpha.3"
  sha256 arm:          "30b9d8ac0ed8b48caaa0de09aa70dd973a82cbbb9b6f6183fc69017b3e56cffc",
         intel:        "838e202e4d511e90d031c46c544f0590c658abe41a9af4ec20ab6231acf5fd57",
         arm64_linux:  "719e434a98edefa52f92d52b8d9ec93ed1d980c75a3d51248f2960b4cf04bf21",
         x86_64_linux: "edc100961611112dc4b921431c019fbbc1b5a246e10e88fe6614a3ba67722e5a"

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
