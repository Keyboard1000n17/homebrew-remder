require "open-uri"

class Remder < Formula
  desc "Render your markdown with lots of bells and whistles!"
  homepage "https://github.com/Keyboard1000n17/remder"
  version "1.1"
  license "GPL-3.0-or-later"

  OS_NAME = OS.mac ? "darwin" : "linux"
  ARCH = Hardware::CPU.arm ? "arm64" : "x64"

  checksums = URI.open("https://github.com/Keyboard1000n17/remder/releases/download/v#{version}/checksums.txt", &:read)
  .lines(chomp: true)
  .map { |line| line.split(/\s+/, 2) }

  url "https://github.com/Keyboard1000n17/remder/releases/download/v#{version}/remder-#{OS_NAME}-#{ARCH}"
  sha256 checksums.find { |checksum| checksum[1] == "remder-#{OS_NAME}-#{ARCH}" }

  def install
    bin.install cached_download => "remder"
  end

  test do
    assert_match "hello world!", shell_output("echo 'hello world!' | #{bin}/remder -o")
  end
end
