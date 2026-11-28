# The Homebrew formula of stuurman-unstable: the stuurman command installed
# under the name that makes it follow release candidates as well as releases.
# It is written for each release candidate and each release newer than the
# last one from a template (the tag and the two SHA-256 values are filled
# in); a change made here by hand is lost with the next one. Homebrew reads
# the version from the urls.
class StuurmanUnstable < Formula
  desc "Command that installs and runs a Ship, release candidates included"
  homepage "https://install.stuurman.io"

  depends_on arch: :arm64

  on_macos do
    on_arm do
      url "https://github.com/twimba/homebrew-stuurman/releases/download/v0.12.0-rc.15/stuurman_v0.12.0-rc.15_darwin_arm64.tar.gz"
      sha256 "9fc20cec49e36ddca982a83114e11de1c4908bd525d017ae49906d0cd3e8bce7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/twimba/homebrew-stuurman/releases/download/v0.12.0-rc.15/stuurman_v0.12.0-rc.15_linux_arm64.tar.gz"
      sha256 "8dc269a1cfe38e3a66956550b946bd13bea75e957595d72b5ddd075c9114cb23"
    end
  end

  def install
    bin.install "stuurman" => "stuurman-unstable"
  end

  def caveats
    <<~EOS
      Run stuurman-unstable install to start a Ship that follows release
      candidates. Docker with Compose is needed.
    EOS
  end

  test do
    assert_match "stuurman v0.12.0-rc.15", shell_output("#{bin}/stuurman-unstable version")
  end
end
