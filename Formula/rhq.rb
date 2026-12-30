class Rhq < Formula
  desc "Clone and find Git repositories in a ghq-compatible directory tree"
  homepage "https://github.com/mkusaka/rhq"
  url "https://github.com/mkusaka/rhq/releases/download/v0.0.1/rhq-0.0.1.tar.gz"
  version "0.0.1"
  sha256 "c55092a5e482b38ef70095fdbdc7ec71329281cad18e1d9116b7abb6a89b917e"
  license "MIT"

  depends_on "rust" => :build
  depends_on "git"

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    ENV["RHQ_ROOT"] = testpath.to_s
    system "git", "init", "-q", "example.com/owner/project"
    assert_equal "example.com/owner/project", shell_output("#{bin}/rhq list").strip
  end
end
