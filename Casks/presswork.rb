cask "presswork" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin.dmg", linux: "unknown-linux-gnu.AppImage"

  version "1.0.0-alpha.2"
  sha256 arm:          "2ea5951ee284334cb80572147a64e1565f7b17585f601fb8fc83110306f9679a",
         intel:        "53f4af4380e1db7be279aac1617228f97294d628d113957def373e1baae685ae",
         arm64_linux:  "8482f51277dc7018859acd61b8e1fdb53776d3a682aff0693d3430481a74dd6d",
         x86_64_linux: "01c945279281996655df5ec8c13bd1bb2581ad93bc5957d6bfea184e2d290431"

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
