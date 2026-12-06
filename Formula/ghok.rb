class Ghok < Formula
  desc "Transparent GitHub CLI wrapper with pre/post hooks and operation normalization"
  homepage "https://github.com/mkusaka/ghok"
  version "0.0.33"
  license "MIT"

  depends_on "gh"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/mkusaka/ghok/releases/download/v0.0.33/ghok_darwin_arm64.tar.gz"
      sha256 "d75f80a00de00dcafdb5e0b90059451b0adbb8efc2b08d2fc3cf11716df91df2"
    else
      url "https://github.com/mkusaka/ghok/releases/download/v0.0.33/ghok_darwin_amd64.tar.gz"
      sha256 "8f094529bf99e0dba0dcb55acbbc25da43ecd70faba50c1b4c11363296499d12"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/mkusaka/ghok/releases/download/v0.0.33/ghok_linux_arm64.tar.gz"
      sha256 "e9b2d2c04aa2f8786fdebb73a2703adc9bf6b6b9c75fecb37163e203559d2259"
    else
      url "https://github.com/mkusaka/ghok/releases/download/v0.0.33/ghok_linux_amd64.tar.gz"
      sha256 "922aa22f1312f3d52d8aa3070f091346e7eeaec0e3d4ca80f04372636f05d7ee"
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
