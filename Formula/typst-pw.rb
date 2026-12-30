class TypstPw < Formula
  desc "Typst with the patches of Presswork"
  homepage "https://getpresswork.github.io/presswork/"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/getpresswork/presswork/releases/download/v1.0.0-alpha.5/typst-pw-v1.0.0-alpha.5-aarch64-apple-darwin.tar.gz"
      sha256 "c9bda4a22f7d68b819fc840b1e3492050e5b1f732c073ba2111d5d4fdf20a28f"
    end
    on_intel do
      url "https://github.com/getpresswork/presswork/releases/download/v1.0.0-alpha.5/typst-pw-v1.0.0-alpha.5-x86_64-apple-darwin.tar.gz"
      sha256 "5703a602e55c15231809b62e3b14780d6d588e26672343690b8e201794efdb2d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/getpresswork/presswork/releases/download/v1.0.0-alpha.5/typst-pw-v1.0.0-alpha.5-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "63f36a6f1bbbe3ba85b24da23d34ce64bebf8d164a92b546cedf9961409be917"
    end
    on_intel do
      url "https://github.com/getpresswork/presswork/releases/download/v1.0.0-alpha.5/typst-pw-v1.0.0-alpha.5-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "476c11a0ceb6c52a00838d9b111a27a306a7f8f77f587962645692c04b529f9c"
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
