class Rhq < Formula
  desc "Clone and find Git repositories in a ghq-compatible directory tree"
  homepage "https://github.com/mkusaka/rhq"
  url "https://github.com/mkusaka/rhq/releases/download/v0.0.6/rhq-0.0.6.tar.gz"
  version "0.0.6"
  sha256 "e5c6d9dad1bba6e116df433f5afc0454456aab69a82857318ffeed8dbabc5338"
  license "MIT"

  bottle do
    root_url "https://github.com/mkusaka/rhq/releases/download/v0.0.6"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "b02157a3f2557b5fc08fca68e59aab089d3bad18be9245ea7534d14f0d49e44b"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "cc59df6cf368a5be8fa9aaf3b08cd87c005e4bafa795536f74f28fc44ffada6f"
  end

  depends_on "rust" => :build

  uses_from_macos "git"

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    ENV["RHQ_ROOT"] = testpath.to_s
    system "git", "init", "-q", "example.com/owner/project"
    assert_equal "example.com/owner/project", shell_output("#{bin}/rhq list").strip
  end
end
