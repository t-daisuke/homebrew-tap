class CcSessionsViewer < Formula
  desc "Terminal UI for browsing Claude Code session history"
  homepage "https://github.com/t-daisuke/cc-sessions-viewer"
  version "0.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/t-daisuke/cc-sessions-viewer/releases/download/v#{version}/cc-sessions-viewer-aarch64-apple-darwin.tar.gz"
      sha256 "e042e39d9f370c75df16714a0a73e68915a3ac1d5bb6d6ecab23b4565a6cbeb8"
    end
    on_intel do
      url "https://github.com/t-daisuke/cc-sessions-viewer/releases/download/v#{version}/cc-sessions-viewer-x86_64-apple-darwin.tar.gz"
      sha256 "ae5e091385adbba398d0ce4b1ba897395adbd3240b68a51e6c7984bdaeee8e2e"
    end
  end

  on_linux do
    url "https://github.com/t-daisuke/cc-sessions-viewer/releases/download/v#{version}/cc-sessions-viewer-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "1fad730fee2242f7eaa3e7883a806eb7b6a592d0302c4d74bb62880c25f9a4be"
  end

  def install
    bin.install "cc-sessions-viewer"
  end
end
