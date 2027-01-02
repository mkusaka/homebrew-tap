class Rhq < Formula
  desc "Clone and find Git repositories in a ghq-compatible directory tree"
  homepage "https://github.com/mkusaka/rhq"
  url "https://github.com/mkusaka/rhq/releases/download/v0.0.7/rhq-0.0.7.tar.gz"
  version "0.0.7"
  sha256 "d1c2778b11bc1906952055cc3664036ea8d1c4c069ee47b32c753faaca82197c"
  license "MIT"

  bottle do
    root_url "https://github.com/mkusaka/rhq/releases/download/v0.0.7"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "2c1d12d19942c5b1ac013ac98f9e09afc7e5c38990d40e6ad91d78982c708638"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "949e7e82868f61a2ca8a42cf6364aef03bb56fe31fd5b636a3507377693d6966"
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
