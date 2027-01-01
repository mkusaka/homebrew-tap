class Ghok < Formula
  desc "Transparent GitHub CLI wrapper with pre/post hooks and operation normalization"
  homepage "https://github.com/mkusaka/ghok"
  version "0.0.35"
  license "MIT"

  depends_on "gh"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/mkusaka/ghok/releases/download/v0.0.35/ghok_darwin_arm64.tar.gz"
      sha256 "aa4e33b6d34589579483d22987c2800062c27fee5bd0fdc270f66df43cf65454"
    else
      url "https://github.com/mkusaka/ghok/releases/download/v0.0.35/ghok_darwin_amd64.tar.gz"
      sha256 "ef9e49ee444e40a8c624274409bfb8952107932f100ac90f7c2fb75929b86677"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/mkusaka/ghok/releases/download/v0.0.35/ghok_linux_arm64.tar.gz"
      sha256 "fbd07f53ba7e067fa20d638597f2bc325be9175ee9af4e17118e9a609bd11804"
    else
      url "https://github.com/mkusaka/ghok/releases/download/v0.0.35/ghok_linux_amd64.tar.gz"
      sha256 "1fda564bbca9935d8b84d26a80ba0f06a062163c47777cf8e81746be8c8fcab5"
    end
  end

  def install
    bin.install "ghok"
  end

  def caveats
    <<~EOS
      ghok is installed but not active. Route `gh` through it in one of two ways:
        ghok shim install                   # every gh on this machine, incl. scripts and agents
        eval "$(ghok shell-init zsh)"       # only gh typed in your shell (bash/fish also supported)
      The shim creates ~/.local/bin/gh -> #{opt_bin}/ghok (shell rc files are not modified);
      put ~/.local/bin before #{HOMEBREW_PREFIX}/bin in PATH. Undo with `ghok shim uninstall`.
      Without a config gh passes through untouched; create one with:
        ghok config init --scope user
      Then check everything with `ghok doctor`.
      Docs ship with the binary (offline): `ghok docs`, `ghok docs search "<query>"`, `ghok actions`.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ghok version")
  end
end
