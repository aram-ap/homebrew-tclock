class Tclock < Formula
  include Language::Python::Shebang

  desc "TTY-clock-style terminal clock with a countdown to a target time"
  homepage "https://github.com/aram-ap/tclock"
  url "https://github.com/aram-ap/tclock/archive/refs/tags/v0.10.7.tar.gz"
  sha256 "23fac96a6889a63490fc4b2e9d2af37961f8a46f6865e78c6fb8b33d22e7c647"
  license "MIT"

  depends_on "python@3.13"

  def install
    system "make", "install-bin", "PREFIX=#{prefix}"
    rewrite_shebang detected_python_shebang, bin/"tclock"
    generate_completions_from_executable(bin/"tclock", "--completions")
  end

  test do
    assert_match "cyan", shell_output("#{bin}/tclock -l")
    assert_match version.to_s, shell_output("#{bin}/tclock --version")
    assert_match "complete -F _tclock tclock", shell_output("#{bin}/tclock --completions bash")
  end
end
