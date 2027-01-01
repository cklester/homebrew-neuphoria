# Written by update.py: change that file, not this one.
class Neuphoria < Formula
  desc "Programming language: small, readable and fast, a modern Euphoria"
  homepage "https://github.com/cklester/neuphoria"
  version "1.0.0-alpha.8"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/cklester/neuphoria/releases/download/v1.0.0-alpha.8/neuphoria-1.0.0-alpha.8-macos-arm64.tar.gz"
      sha256 "a05f58e1e15404cb944fe5ebdf6b26b20d26283572426d38f661fe6f86d5006d"
    end
    on_intel do
      url "https://github.com/cklester/neuphoria/releases/download/v1.0.0-alpha.8/neuphoria-1.0.0-alpha.8-macos-x64.tar.gz"
      sha256 "6823a551d59e210c7f12545b4fd80144ebcecfd418775b065a5031c9125a4b6c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cklester/neuphoria/releases/download/v1.0.0-alpha.8/neuphoria-1.0.0-alpha.8-linux-arm64.tar.gz"
      sha256 "17533a6d0aacaff6f994964e0189e6536fa15edd67ed7cc2aa9a78bd70e77cc4"
    end
    on_intel do
      url "https://github.com/cklester/neuphoria/releases/download/v1.0.0-alpha.8/neuphoria-1.0.0-alpha.8-linux-x64.tar.gz"
      sha256 "89b43e2f7b59eba7848d1b656abaa4fab8eb1c99237df5c86ff4de7c60ea1dd3"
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
