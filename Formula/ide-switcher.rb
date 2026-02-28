# typed: false
# frozen_string_literal: true

class IdeSwitcher < Formula
  desc "Instantly switch your default IDE for all file extensions"
  homepage "https://github.com/jelias/ide-switcher"
  version "VERSION_PLACEHOLDER"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "ARM64_URL_PLACEHOLDER"
      sha256 "ARM64_SHA_PLACEHOLDER"

      def install
        bin.install "ide-switcher-darwin-arm64" => "ide-switcher"
      end
    else
      url "X64_URL_PLACEHOLDER"
      sha256 "X64_SHA_PLACEHOLDER"

      def install
        bin.install "ide-switcher-darwin-x64" => "ide-switcher"
      end
    end
  end

  def caveats
    <<~EOS
      ide-switcher uses `duti` to set macOS file associations.
      If duti is not installed, ide-switcher will install it automatically
      the first time you run it (requires Homebrew).
    EOS
  end

  test do
    assert_match "ide-switcher", shell_output("#{bin}/ide-switcher --version")
  end
end
