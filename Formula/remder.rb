require "open-uri"

class Remder < Formula
  desc "Render your markdown with lots of bells and whistles!"
  homepage "https://github.com/Keyboard1000n17/remder"
  version "1.1"
  license "GPL-3.0-or-later"

  checksums = URI.open("https://github.com/Keyboard1000n17/remder/releases/download/v#{version}/checksums.txt", &:read)
  .lines(chomp: true)                                                                                                  
  .map { |line| line.split(/\s+/, 2) }                                                                                 

  on_macos do
    on_arm do
      url "https://github.com/Keyboard1000n17/remder/releases/download/remder-v#{version}/remder-darwin-arm64"
    sha256 checksums.find { |checksum| checksum[1] == "remder-darwin-arm64"}&.first
    end
    on_intel do
      url "https://github.com/Keyboard1000n17/remder/releases/download/remder-v#{version}/remder-darwin-x64"
      sha256 checksums.find { |checksum| checksum[1] == "remder-darwin-x64"}&.first
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Keyboard1000n17/remder/releases/download/remder-v#{version}/remder-linux-arm64"
      sha256 checksums.find { |checksum| checksum[1] == "remder-linux-arm64"}&.first
    end
    on_intel do
      url "https://github.com/Keyboard1000n17/remder/releases/download/remder-v#{version}/remder-linux-x64"
      sha256 checksums.find { |checksum| checksum[1] == "remder-linux-x64"}&.first
    end
  end

  def install
    bin.install cached_download => "remder"
  end

  test do
    assert_match "hello world!", shell_output("echo 'hello world!' | #{bin}/remder -o")
  end
end
