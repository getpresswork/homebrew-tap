class TypstPw < Formula
  desc "Typst with the patches of Presswork"
  homepage "https://getpresswork.github.io/presswork/"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/getpresswork/presswork/releases/download/v@VERSION@/typst-pw-v@VERSION@-aarch64-apple-darwin.tar.gz"
      sha256 "@MAC_ARM@"
    end
    on_intel do
      url "https://github.com/getpresswork/presswork/releases/download/v@VERSION@/typst-pw-v@VERSION@-x86_64-apple-darwin.tar.gz"
      sha256 "@MAC_INTEL@"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/getpresswork/presswork/releases/download/v@VERSION@/typst-pw-v@VERSION@-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "@LINUX_ARM@"
    end
    on_intel do
      url "https://github.com/getpresswork/presswork/releases/download/v@VERSION@/typst-pw-v@VERSION@-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "@LINUX_INTEL@"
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
