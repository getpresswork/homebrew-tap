# Homebrew tap of Presswork

[Presswork](https://getpresswork.github.io/presswork/) is a desktop application to write, typeset, and publish books with Typst. This tap installs it on macOS and Linux:

```sh
brew install --cask getpresswork/tap/presswork
```

The tap also has `typst-pw`, the command-line program of Typst with the patches of Presswork:

```sh
brew install getpresswork/tap/typst-pw
```

`brew upgrade` installs each new release.

On macOS, Presswork has no Apple signature yet, so macOS stops its first start. Select **Done** in the message, and not **Move to Trash**. Then open **System Settings** > **Privacy & Security**, and select **Open Anyway** at the end of the page. The guide has [pictures of these steps](https://getpresswork.github.io/presswork/guide/install.html#macos).

## Maintain the tap

A workflow looks for a new release each three hours. It writes the files in `Casks` and `Formula` from the files in `templates`, and then a different workflow installs the two programs on macOS and Linux. To change the cask or the formula, change its file in `templates`, and start the workflow **Update**.
