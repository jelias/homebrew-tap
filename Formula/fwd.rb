# typed: false
# frozen_string_literal: true

class Fwd < Formula
  desc "Port forwarding between a Mac and a remote dev box over one ssh socket"
  homepage "https://github.com/jelias/fwd"
  url "https://github.com/jelias/fwd/archive/refs/tags/v0.1.1.tar.gz"
  sha256 "ae619b4f8cb715c5113cc60b93f59304f3b07cb7d25f8d66732328778a5fe7a3"
  license "MIT"
  head "https://github.com/jelias/fwd.git", branch: "main"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w -X main.version=#{version}")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fwd version")
  end
end
