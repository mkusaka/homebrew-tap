class Gtok < Formula
  desc "Transparent Git wrapper with pre/post hooks and operation normalization"
  homepage "https://github.com/mkusaka/gtok"
  version "0.0.5"
  license "MIT"

  depends_on "git"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/mkusaka/gtok/releases/download/v0.0.5/gtok_0.0.5_darwin_arm64.tar.gz"
      sha256 "28c0c88e206b27ac7dac17660933aee00784975f9f5d514c4f29e32ec472e799"
    else
      url "https://github.com/mkusaka/gtok/releases/download/v0.0.5/gtok_0.0.5_darwin_amd64.tar.gz"
      sha256 "4b68ce53ec9c16b1a535a9574aae0b98fc3e2173567048248f26e4215411718b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/mkusaka/gtok/releases/download/v0.0.5/gtok_0.0.5_linux_arm64.tar.gz"
      sha256 "d294033619732cca163ce679dfb91de37cba2ec8534c26a9114b8f4eec02cff6"
    else
      url "https://github.com/mkusaka/gtok/releases/download/v0.0.5/gtok_0.0.5_linux_amd64.tar.gz"
      sha256 "e98364ff52e0562cd05376648ab52d3c3d63907f0ec099dbfe83de3bad82aae5"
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
