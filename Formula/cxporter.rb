class Cxporter < Formula
  desc "Direct CLI access to Codex-authenticated MCP servers"
  homepage "https://github.com/mkusaka/cxporter"
  version "0.2.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/mkusaka/cxporter/releases/download/v0.2.1/cxporter-0.2.1-darwin-arm64.tar.gz"
      sha256 "117cde03a35cde24c2d09eb173ca3509d0233c5bfbec969a99238391eb244dab"
    else
      url "https://github.com/mkusaka/cxporter/releases/download/v0.2.1/cxporter-0.2.1-darwin-x64.tar.gz"
      sha256 "d6156b566927f5d73113f4f8e9899f3f310988660390a027d690994b49569baf"
    end
  end

  def install
    bin.install "cxporter"
    (pkgshare/"skills").install Dir["skills/*"]
  end

  def caveats
    <<~EOS
      The bundled agent skill was installed to:
        #{opt_pkgshare}/skills

      Install it with npx skills:
        npx -y skills add "#{opt_pkgshare}/skills" -y --copy
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cxporter --version")
  end
end
