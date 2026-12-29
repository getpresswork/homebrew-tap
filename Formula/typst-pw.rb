class TypstPw < Formula
  desc "Typst with the patches of Presswork"
  homepage "https://getpresswork.github.io/presswork/"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/getpresswork/presswork/releases/download/v1.0.0-alpha.3/typst-pw-v1.0.0-alpha.3-aarch64-apple-darwin.tar.gz"
      sha256 "4834fa49c8f4521079443d5f818e8089684c52b5536e1248484587c6a51b6509"
    end
    on_intel do
      url "https://github.com/getpresswork/presswork/releases/download/v1.0.0-alpha.3/typst-pw-v1.0.0-alpha.3-x86_64-apple-darwin.tar.gz"
      sha256 "18469cc958d2306c77b2a31889c54a4f306b058a83d72cc5a4502246ffaf5935"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/getpresswork/presswork/releases/download/v1.0.0-alpha.3/typst-pw-v1.0.0-alpha.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d5e3349f2012d7691825d60c926411dfa1a1cc15dd9170d3c7b7fe5382742f47"
    end
    on_intel do
      url "https://github.com/getpresswork/presswork/releases/download/v1.0.0-alpha.3/typst-pw-v1.0.0-alpha.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5e3f909443bd48ddff95e29992059bc259f80d25ea619a357cd421c7731cc7ee"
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
