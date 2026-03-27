class TmExclusions < Formula
  desc "macOS Time Machine exclusion manager for developer machines"
  homepage "https://github.com/qveys/tm-exclusions"
  url "https://github.com/qveys/tm-exclusions/archive/refs/tags/v2.1.0.tar.gz"
  sha256 "bbacfc7e4533d1c7314dba6c6776142626eb9c268bb828aaebcb7c2e7ff8a789"
  license "MIT"

  depends_on :macos

  def install
    libexec.install "tm_exclusions.sh"
    libexec.install "config"
    libexec.install "locales"
    (bin/"tm-exclusions").write <<~SH
      #!/bin/bash
      exec "#{libexec}/tm_exclusions.sh" "$@"
    SH
  end

  test do
    assert_match "tm-exclusions v#{version}", shell_output("#{bin}/tm-exclusions --version")
  end
end
