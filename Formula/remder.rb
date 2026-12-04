require "open-uri"

class Remder < Formula
  desc "Render your markdown with lots of bells and whistles!"
  homepage "https://github.com/Keyboard1000n17/remder"
  version "1.1"
  license "GPL-3.0-or-later"

remder-linux-x64

  on_macos do
    on_arm do
      url "https://github.com/Keyboard1000n17/remder/releases/download/remder-v#{version}/remder-darwin-arm64"
      sha256 "65e3c47bd4e600323db8e1325a28682d7cd8ae9e9ca3198915fa06076a750af6  "
    end
    on_intel do
      url "https://github.com/Keyboard1000n17/remder/releases/download/remder-v#{version}/remder-darwin-x64"
      sha256 "b1d39764b642eca22db9eaacd2de45e76bd6d4a4225593dae7d8224830bdc315"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Keyboard1000n17/remder/releases/download/remder-v#{version}/remder-linux-arm64"
      sha256 "673f929de9f9d7feb4992aff5ecab38f416429f39270f87fc236194899f0befd"
    end
    on_intel do
      url "https://github.com/Keyboard1000n17/remder/releases/download/remder-v#{version}/remder-linux-x64"
      sha256 "558a029f0634956f24843a6a6241073e438c346a30805112d12f2548c0720511"
    end
  end

  def install
    bin.install cached_download => "remder"
  end

  test do
    assert_match "hello world!", shell_output("echo 'hello world!' | #{bin}/remder -o")
  end
end
