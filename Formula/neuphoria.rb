# Written by update.py: change that file, not this one.
class Neuphoria < Formula
  desc "Programming language: small, readable and fast, a modern Euphoria"
  homepage "https://github.com/cklester/neuphoria"
  version "1.0.0-alpha.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/cklester/neuphoria/releases/download/v1.0.0-alpha.3/neuphoria-1.0.0-alpha.3-macos-arm64.tar.gz"
      sha256 "1aa16498de5d1ff8e95c3f5d0e21da22d953a125b539525a686b38c134809723"
    end
    on_intel do
      url "https://github.com/cklester/neuphoria/releases/download/v1.0.0-alpha.3/neuphoria-1.0.0-alpha.3-macos-x64.tar.gz"
      sha256 "8dc847e7e1a22d32b9754cea8867d8cc7dc0b672def4f31f26a76dda0236d574"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cklester/neuphoria/releases/download/v1.0.0-alpha.3/neuphoria-1.0.0-alpha.3-linux-arm64.tar.gz"
      sha256 "96e421890e1d33a330bc8d53d56decfc98bc46b35a1108974a5abe8a673dda91"
    end
    on_intel do
      url "https://github.com/cklester/neuphoria/releases/download/v1.0.0-alpha.3/neuphoria-1.0.0-alpha.3-linux-x64.tar.gz"
      sha256 "2f8a9fa3f1cc09b36d4a7045c9dfc542d08e77296be052c5acf843c652eb4d3d"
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
