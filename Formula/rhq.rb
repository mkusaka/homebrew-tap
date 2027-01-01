class Rhq < Formula
  desc "Clone and find Git repositories in a ghq-compatible directory tree"
  homepage "https://github.com/mkusaka/rhq"
  url "https://github.com/mkusaka/rhq/releases/download/v0.0.4/rhq-0.0.4.tar.gz"
  version "0.0.4"
  sha256 "d96cdd7a78bd2902fa92b4faa23024189decc63b268027c0e8d400fcf9aa43dd"
  license "MIT"

  bottle do
    root_url "https://github.com/mkusaka/rhq/releases/download/v0.0.4"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "35a59744c2a5be2e14cc64cf4a585699c25539c2ba9e5948079705b31af93b4f"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "20b965d3cc6dad49e4eb7961355d183d7fcace1eca554400c2b596f639c050b3"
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
