cask "presswork" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin.dmg", linux: "unknown-linux-gnu.AppImage"

  version "1.0.0-alpha.7"
  sha256 arm:          "61c4964a570f0d26a4dae88e931f1cc08519e5245e942ae17d4c7beb09274ef3",
         intel:        "c8feee62abb25d762b48f2b6bcab305728f05dbf1042e657b0908f14ead8194c",
         arm64_linux:  "0969924a6eda2ac870bf5a131002af3c3bfdb7236c473964506eaee3bbe69c1a",
         x86_64_linux: "1076df5178115861c4572a70bef01782725b837afca946a1ed488cf542692e96"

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
