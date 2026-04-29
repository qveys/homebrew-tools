class TmExclusions < Formula
  desc "macOS Time Machine exclusion manager for developer machines"
  homepage "https://github.com/qveys/tm-exclusions"
  url "https://github.com/qveys/tm-exclusions/archive/refs/tags/v1.2.0.tar.gz"
  sha256 "956ac2682441dfdbfd23a92305f042bec7075bdc5c0f4a730e0b7f86f5c497b1"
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
