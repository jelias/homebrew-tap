# typed: false
# frozen_string_literal: true

class Fwd < Formula
  desc "Port forwarding between a Mac and a remote dev box over one ssh socket"
  homepage "https://github.com/jelias/fwd"
  url "https://github.com/jelias/fwd/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "e427869bea12376b3e9258fcf721309786ab3da7d3d33187706f7b3a0f23396a"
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
