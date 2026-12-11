class Ghok < Formula
  desc "Transparent GitHub CLI wrapper with pre/post hooks and operation normalization"
  homepage "https://github.com/mkusaka/ghok"
  version "0.0.34"
  license "MIT"

  depends_on "gh"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/mkusaka/ghok/releases/download/v0.0.34/ghok_darwin_arm64.tar.gz"
      sha256 "162e44595de651c5c0256319cedd3d386399684785c877a241c95ca1d3270871"
    else
      url "https://github.com/mkusaka/ghok/releases/download/v0.0.34/ghok_darwin_amd64.tar.gz"
      sha256 "ba2e16ce49c308cf18df2834960211cca62b800ae749b5de69e15217f195d76c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/mkusaka/ghok/releases/download/v0.0.34/ghok_linux_arm64.tar.gz"
      sha256 "9bc7c7f8c9d29d5aabcb43f7b2685e376cf846ef5cf45b5b7fc6abf2a9430e37"
    else
      url "https://github.com/mkusaka/ghok/releases/download/v0.0.34/ghok_linux_amd64.tar.gz"
      sha256 "517890c5f95e95d4aa40544b1a4253ceabdd5019a835703e835677c2dc4dd4f9"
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
