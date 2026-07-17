# Homebrew formula for `jumper`.
#
# Lives at Formula/jumper.rb in chijiooke/homebrew-tap.
# After each release, bump `version` and `sha256` (printed by build-release.sh).
class Jumper < Formula
  desc "Terminal endless-runner: hop the fox over the cacti"
  homepage "https://github.com/chijiooke/jumper"
  version "0.1.1"
  url "https://github.com/chijiooke/jumper/releases/download/v#{version}/jumper-v#{version}-darwin-universal.tar.gz"
  sha256 "39bf39e96116f66aa44278c130571d63427237905ed8c44c0a98676136b7c537"
  license "MIT"

  def install
    bin.install "jumper"
  end

  test do
    # The game needs a TTY, so just verify the binary installed and is runnable.
    assert_predicate bin/"jumper", :executable?
  end
end
