class Gtok < Formula
  desc "Transparent Git wrapper with pre/post hooks and operation normalization"
  homepage "https://github.com/mkusaka/gtok"
  version "0.0.4"
  license "MIT"

  depends_on "git"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/mkusaka/gtok/releases/download/v0.0.4/gtok_0.0.4_darwin_arm64.tar.gz"
      sha256 "e613d46c83e120314b1ae039c01aa03b6ca4d4512f2742a1962aa601f20f782d"
    else
      url "https://github.com/mkusaka/gtok/releases/download/v0.0.4/gtok_0.0.4_darwin_amd64.tar.gz"
      sha256 "a03495f19b0e096f5c76cc184f427b55e94f44d5eb5c9f539614f1b600a65f9e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/mkusaka/gtok/releases/download/v0.0.4/gtok_0.0.4_linux_arm64.tar.gz"
      sha256 "22dcd99afeafdb773939a753d0ae71f172a80573424dc316fcef7ecdbe846fdf"
    else
      url "https://github.com/mkusaka/gtok/releases/download/v0.0.4/gtok_0.0.4_linux_amd64.tar.gz"
      sha256 "fa418d89304244861a3b064084148d8e46750a6321a2f7f35f2235b0b7cabcef"
    end
  end

  def install
    bin.install "gtok"
  end

  def caveats
    <<~EOS
      gtok is installed but not active. Route `git` through it in one of two ways:
        gtok shim install                   # every git on this machine, incl. scripts and agents
        eval "$(gtok shell-init zsh)"        # only git typed in your shell (bash/fish also supported)
      The shim creates ~/.local/bin/git -> #{opt_bin}/gtok (shell rc files are not modified);
      put ~/.local/bin before #{HOMEBREW_PREFIX}/bin in PATH. Undo with `gtok shim uninstall`.
      Without a config git passes through untouched; create one with:
        gtok config init --scope user
      Then check everything with `gtok doctor`.
      Docs ship with the binary (offline): `gtok docs`, `gtok docs search "<query>"`, `gtok actions`.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gtok version")
  end
end
