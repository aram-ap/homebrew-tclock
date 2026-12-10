class Tclock < Formula
  include Language::Python::Shebang

  desc "TTY-clock-style terminal clock with a countdown to a target time"
  homepage "https://github.com/aram-ap/tclock"
  url "https://github.com/aram-ap/tclock/archive/refs/tags/v0.7.0.tar.gz"
  sha256 "8ea282b8802396e86b9c7a7921bc0c4715ca34ae48f14a321e6c6bd66aec113b"
  license "MIT"

  depends_on "python@3.13"

  def install
    system "make", "install", "PREFIX=#{prefix}"
    rewrite_shebang detected_python_shebang, bin/"tclock"
  end

  test do
    assert_match "cyan", shell_output("#{bin}/tclock -l")
    assert_match version.to_s, shell_output("#{bin}/tclock --version")
  end
end
