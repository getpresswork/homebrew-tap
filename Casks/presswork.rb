cask "presswork" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin.dmg", linux: "unknown-linux-gnu.AppImage"

  version "1.0.0-alpha.6"
  sha256 arm:          "1c169a216c763adea41fd141d065ba70a3dc8f15b309ec2f71a11b6d6da31fb8",
         intel:        "3f9c99f69089e22c104aab5d1b274ff5dc2e56aa22c803c819fe08aa51a34462",
         arm64_linux:  "31d206daf4c5f952a0070ef152821e24971b4db504d23349f9af3945e69e6ff6",
         x86_64_linux: "449fecb2bf90a923b9d9845f9951f9f7d5bdc8c40b82846ae3a34b133e82ebf8"

  on_macos do
    depends_on macos: :ventura

    app "Presswork.app"

    zap trash: [
      "~/Library/Application Support/io.github.getpresswork.Presswork",
      "~/Library/Caches/io.github.getpresswork.Presswork",
    ]

    caveats <<~EOS
      Presswork has no Apple signature yet, so macOS stops its first start.
      Select Done in the message, and not Move to Trash. Then open
      System Settings > Privacy & Security, and select Open Anyway at the end of the page.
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
