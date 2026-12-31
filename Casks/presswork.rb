cask "presswork" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin.dmg", linux: "unknown-linux-gnu.AppImage"

  version "1.0.0-alpha.5"
  sha256 arm:          "bf709f7ddaaa7b4e6f4a514122bb594afcc23435128d7e147fe8bda064ba6aa1",
         intel:        "9af919bc97dd77bbf540917ac691ac02032dadc598f35f13bea9b154aacf97da",
         arm64_linux:  "ba361f836064908b8bc16f63099bdc57be244e3fef0a755b598c076f787818c1",
         x86_64_linux: "0a6df29ddcb5693e2c9935d5786445b1be0304490703665c2a80aa3968d3bfe5"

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
