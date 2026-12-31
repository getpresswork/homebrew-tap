class TypstPw < Formula
  desc "Typst with the patches of Presswork"
  homepage "https://getpresswork.github.io/presswork/"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/getpresswork/presswork/releases/download/v1.0.0-alpha.6/typst-pw-v1.0.0-alpha.6-aarch64-apple-darwin.tar.gz"
      sha256 "5b5f9d420f98d68563c2705bcde4954abe9a093d7489b7098d19046a7fdef234"
    end
    on_intel do
      url "https://github.com/getpresswork/presswork/releases/download/v1.0.0-alpha.6/typst-pw-v1.0.0-alpha.6-x86_64-apple-darwin.tar.gz"
      sha256 "d271a9daae0868baa610f873f55640cc645703e459db492d359682aad4139e71"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/getpresswork/presswork/releases/download/v1.0.0-alpha.6/typst-pw-v1.0.0-alpha.6-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ddf3793db6eeef3b8cc5f0860d851d311d5d8aad426fc9e992bf6f97f53b348d"
    end
    on_intel do
      url "https://github.com/getpresswork/presswork/releases/download/v1.0.0-alpha.6/typst-pw-v1.0.0-alpha.6-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a931b2f530c37211be05349464b345c466018d89eb753fff9aaa5d1f45c8a827"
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
