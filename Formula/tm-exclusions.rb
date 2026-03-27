class TmExclusions < Formula
  desc "macOS Time Machine exclusion manager for developer machines"
  homepage "https://github.com/qveys/tm-exclusions"
  url "https://github.com/qveys/tm-exclusions/archive/refs/tags/v2.1.1.tar.gz"
  sha256 "9faf7cc78bced511ee84f3687eaaca77d5f8e6a492408bae98587117abbc7b1c"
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
