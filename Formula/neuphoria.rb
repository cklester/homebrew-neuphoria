# Written by update.py: change that file, not this one.
class Neuphoria < Formula
  desc "Programming language: small, readable and fast, a modern Euphoria"
  homepage "https://github.com/cklester/neuphoria"
  version "1.0.0-alpha.7"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/cklester/neuphoria/releases/download/v1.0.0-alpha.7/neuphoria-1.0.0-alpha.7-macos-arm64.tar.gz"
      sha256 "5456f6f7d9476d234404c83afb6810088f7f920ddada3e3338a88891a8f7c859"
    end
    on_intel do
      url "https://github.com/cklester/neuphoria/releases/download/v1.0.0-alpha.7/neuphoria-1.0.0-alpha.7-macos-x64.tar.gz"
      sha256 "99bf92fdf889763fdf3a69f4decec7e48065a76b8379c5c62e57d2a52e0ba3f4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cklester/neuphoria/releases/download/v1.0.0-alpha.7/neuphoria-1.0.0-alpha.7-linux-arm64.tar.gz"
      sha256 "80c9211ebd2d04e2699345d5981842cec87f2670c450b6779135d61153ba2f2e"
    end
    on_intel do
      url "https://github.com/cklester/neuphoria/releases/download/v1.0.0-alpha.7/neuphoria-1.0.0-alpha.7-linux-x64.tar.gz"
      sha256 "f992ed621d843d4b5d4e9c9ccb970dd74ab13993afec3ed8b6e01380307da908"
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
