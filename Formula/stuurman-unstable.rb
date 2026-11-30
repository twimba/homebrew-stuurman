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
      url "https://github.com/twimba/homebrew-stuurman/releases/download/v0.12.0/stuurman_v0.12.0_darwin_arm64.tar.gz"
      sha256 "9dc6e31b4630c84b568fd7440edcff173ca896894dbe87e05db46310d633c77d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/twimba/homebrew-stuurman/releases/download/v0.12.0/stuurman_v0.12.0_linux_arm64.tar.gz"
      sha256 "aadead15ed7b9711ab4fe9e11c6d4b69bfbc3d11579fb7ec7c9489413d6fa9ac"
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
    assert_match "stuurman v0.12.0", shell_output("#{bin}/stuurman-unstable version")
  end
end
