require "open-uri"

class Remder < Formula
  desc "Render your markdown with lots of bells and whistles!"
  homepage "https://github.com/Keyboard1000n17/remder"
  version "1.1"
  license "GPL-3.0-or-later"

  os_name ""
  arch ""

  checksums = URI.open("https://github.com/Keyboard1000n17/remder/releases/download/v#{version}/checksums.txt", &:read)
  .lines(chomp: true)
  .map { |line| line.split(/\s+/, 2) }

  on_macos do
    os_name "darwin"
  end

  on_linux do
    os_name "linux"
  end

  on_arm do
    arch "arm64"
  end
  
  on_intel do
    arch "x64"
  end

  url "https://github.com/Keyboard1000n17/remder/releases/download/v#{version}/remder-#{os_name}-#{arch}"
  sha256 checksums.find { |checksum| checksum[1] == "remder-#{os_name}-#{arch}" }

  def install
    bin.install cached_download => "remder"
  end

  test do
    assert_match "hello world!", shell_output("echo 'hello world!' | #{bin}/remder -o")
  end
end
