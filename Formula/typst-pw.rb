class TypstPw < Formula
  desc "Typst with the patches of Presswork"
  homepage "https://getpresswork.github.io/presswork/"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/getpresswork/presswork/releases/download/v1.0.0-alpha.7/typst-pw-v1.0.0-alpha.7-aarch64-apple-darwin.tar.gz"
      sha256 "e73a24c247796bf91b664eeaee2b512ac24b9f3e227949c19b1a5a45399626b7"
    end
    on_intel do
      url "https://github.com/getpresswork/presswork/releases/download/v1.0.0-alpha.7/typst-pw-v1.0.0-alpha.7-x86_64-apple-darwin.tar.gz"
      sha256 "d3251e9ebd4be21a196dbad7076ff9aea6316739bac648cc20b271abdd493977"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/getpresswork/presswork/releases/download/v1.0.0-alpha.7/typst-pw-v1.0.0-alpha.7-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b5bcc7d6951efb1824efeff7c01b49159b510b44a3569564192e23c673c5713a"
    end
    on_intel do
      url "https://github.com/getpresswork/presswork/releases/download/v1.0.0-alpha.7/typst-pw-v1.0.0-alpha.7-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d51e3fe37aa1e78643ad990fd5321d3c50964d95c58b4f9d0533255d67b204fb"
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
