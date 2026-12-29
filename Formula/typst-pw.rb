class TypstPw < Formula
  desc "Typst with the patches of Presswork"
  homepage "https://getpresswork.github.io/presswork/"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/getpresswork/presswork/releases/download/v1.0.0-alpha.2/typst-pw-v1.0.0-alpha.2-aarch64-apple-darwin.tar.gz"
      sha256 "7ce96776cbefeccc67cc9894a7b9afb4349b829810ace8f213123e82f29bf511"
    end
    on_intel do
      url "https://github.com/getpresswork/presswork/releases/download/v1.0.0-alpha.2/typst-pw-v1.0.0-alpha.2-x86_64-apple-darwin.tar.gz"
      sha256 "cfac48cd4ee4804a046db9ecdee8e874ebc7c241d47e373a08cf56ab24777fc2"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/getpresswork/presswork/releases/download/v1.0.0-alpha.2/typst-pw-v1.0.0-alpha.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5a327fd0a96d2be854a3ad41dd8bf694412771462fae132bab60b619b9869846"
    end
    on_intel do
      url "https://github.com/getpresswork/presswork/releases/download/v1.0.0-alpha.2/typst-pw-v1.0.0-alpha.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5e006b194ec0c86600e5e590c907d7d5832bde1d1affd00b51da53582f47d8e4"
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
