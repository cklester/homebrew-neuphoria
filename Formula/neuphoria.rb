# Written by update.py: change that file, not this one.
class Neuphoria < Formula
  desc "Programming language: small, readable and fast, a modern Euphoria"
  homepage "https://github.com/cklester/neuphoria"
  version "1.0.0-alpha.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/cklester/neuphoria/releases/download/v1.0.0-alpha.5/neuphoria-1.0.0-alpha.5-macos-arm64.tar.gz"
      sha256 "54ace82774c5ef44e31b5a3f0084022bfb91dc7716eac9a4c906d69c28815463"
    end
    on_intel do
      url "https://github.com/cklester/neuphoria/releases/download/v1.0.0-alpha.5/neuphoria-1.0.0-alpha.5-macos-x64.tar.gz"
      sha256 "b83bc68fc84d44a5cd954f18527584893e1b492a1881bc2da528a4c5b6cd9e07"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cklester/neuphoria/releases/download/v1.0.0-alpha.5/neuphoria-1.0.0-alpha.5-linux-arm64.tar.gz"
      sha256 "9f019fe86728677bc221795e6ab33bdb12904b30903d800dd0e6abf2c0ca849c"
    end
    on_intel do
      url "https://github.com/cklester/neuphoria/releases/download/v1.0.0-alpha.5/neuphoria-1.0.0-alpha.5-linux-x64.tar.gz"
      sha256 "41b1f5d129b43d6dabab4b438ac05915c0a71ee05e6680421e55eae1d31846b0"
    end
  end

  # The files stay as the release has them.
  skip_clean "libexec"

  def install
    libexec.install Dir["*"]
    bin.write_exec_script libexec/"bin/neu", libexec/"bin/neuc", libexec/"bin/neupkg"
  end

  test do
    (testpath/"hello.neu").write 'puts(1, "hello\n")'
    assert_equal "hello\n", shell_output("#{bin}/neu -batch hello.neu")
    system bin/"neuc", "-batch", "hello.neu"
    assert_equal "hello\n", shell_output("./hello")
    system bin/"neupkg", "new", "game"
    assert_match "Hello from game!", shell_output("#{bin}/neu -batch game/game.neu")
  end
end
