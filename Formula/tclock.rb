class Tclock < Formula
  include Language::Python::Shebang

  desc "TTY-clock-style terminal clock with a countdown to a target time"
  homepage "https://github.com/aram-ap/tclock"
  url "https://github.com/aram-ap/tclock/archive/refs/tags/v0.8.4.tar.gz"
  sha256 "248aee40b11cfb5d8b57a626dcb96a64497f5701387d6e83d32475ddd4e1958e"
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
