class Tclock < Formula
  include Language::Python::Shebang

  desc "TTY-clock-style terminal clock with a countdown to a target time"
  homepage "https://github.com/aram-ap/tclock"
  url "https://github.com/aram-ap/tclock/archive/refs/tags/v0.5.1.tar.gz"
  sha256 "729de368cf9f6459ecb9c2c14888ded87524cf2050f4056ee1d2be6105f064db"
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
