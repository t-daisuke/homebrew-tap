class Passk < Formula
  desc "Measure how often a coding agent solves benchmark tasks (pass@k)"
  homepage "https://github.com/t-daisuke/passk"
  version "0.0.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/t-daisuke/passk/releases/download/v#{version}/passk_darwin_arm64.tar.gz"
      sha256 "a988b23b5268ba9c5b9edda3600aa53bc38d57aa0d0b051b682b61197847a5ca"
    end
    on_intel do
      url "https://github.com/t-daisuke/passk/releases/download/v#{version}/passk_darwin_amd64.tar.gz"
      sha256 "c559889a75fbc579b743ea14ee5f6c84138c414da1ee4a88dd31137c551f2963"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/t-daisuke/passk/releases/download/v#{version}/passk_linux_arm64.tar.gz"
      sha256 "c1bda423b1885a4dc5c51d454ff1898e6fd2ef5507b5caf92b5328c272b7fc44"
    end
    on_intel do
      url "https://github.com/t-daisuke/passk/releases/download/v#{version}/passk_linux_amd64.tar.gz"
      sha256 "151e5f7ddd441a82bd69f5f1ac9eb6ec44718bbd9aedce21fa4e7b04661592ff"
    end
  end

  def install
    bin.install "passk"
  end

  def caveats
    <<~EOS
      passk keeps saved results, a token file and caches outside Homebrew.
      Before "brew uninstall passk", delete them with:
        passk uninstall --yes
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/passk version")
  end
end
