class TypstPw < Formula
  desc "Typst with the patches of Presswork"
  homepage "https://getpresswork.github.io/presswork/"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/getpresswork/presswork/releases/download/v1.0.0-alpha.4/typst-pw-v1.0.0-alpha.4-aarch64-apple-darwin.tar.gz"
      sha256 "619315dd2e9e82bf88d090e66181e564fd3250b2e0ed2172ba3cf5f926972d8a"
    end
    on_intel do
      url "https://github.com/getpresswork/presswork/releases/download/v1.0.0-alpha.4/typst-pw-v1.0.0-alpha.4-x86_64-apple-darwin.tar.gz"
      sha256 "5e779aaad98287233a41a5fd2bc2e7b0cd43390bfff739e808fe3eeb17980b62"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/getpresswork/presswork/releases/download/v1.0.0-alpha.4/typst-pw-v1.0.0-alpha.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c5c41777534a31a0fa23b36e26eb01fe2a7dc247e34193cd72d8963597cb59b1"
    end
    on_intel do
      url "https://github.com/getpresswork/presswork/releases/download/v1.0.0-alpha.4/typst-pw-v1.0.0-alpha.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d9b298542c1b4474a510d47a55ad71d6dc8a03d4e5d1cde327dc6d9ab918928d"
    end
  end

  def install
    bin.install "typst-pw"
    bash_completion.install "completions/typst-pw.bash" => "typst-pw"
    zsh_completion.install "completions/_typst-pw"
    fish_completion.install "completions/typst-pw.fish"
  end

  test do
    (testpath/"book.typ").write "= One\n#pagebreak()\n= Two\n"
    system bin/"typst-pw", "compile", "book.typ"
    assert_path_exists testpath/"book.pdf"
    assert_match "-pw ", shell_output("#{bin}/typst-pw --version")
  end
end
