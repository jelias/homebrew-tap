# typed: false
# frozen_string_literal: true

class Fwd < Formula
  desc "Port forwarding between a Mac and a remote dev box over one ssh socket"
  homepage "https://github.com/jelias/fwd"
  url "https://github.com/jelias/fwd/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "34acbca59027d960de882270293b15ff0b610c438ca80a13af323e20ed82778a"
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
