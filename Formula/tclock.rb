class Tclock < Formula
  include Language::Python::Shebang

  desc "TTY-clock-style terminal clock with a countdown to a target time"
  homepage "https://github.com/aram-ap/tclock"
  url "https://github.com/aram-ap/tclock/archive/refs/tags/v0.9.0.tar.gz"
  sha256 "0d72fb1740deec2e0aaca2afa40e080ae83ddde21d83e754b6d0c25e1bd7b4d2"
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
