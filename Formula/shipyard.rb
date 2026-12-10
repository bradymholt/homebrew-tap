class Shipyard < Formula
  desc "Local dashboard for your Git branches and GitHub pull requests"
  homepage "https://github.com/bradymholt/shipyard"
  url "https://github.com/bradymholt/shipyard/archive/refs/tags/v1.0.4.tar.gz"
  sha256 "b11b27778b549ca09419944bc17e7e165be2d7e1844f1e90c3bb8bd7b1458ebf"
  license "MIT"

  depends_on "gh"
  depends_on "python@3"

  def install
    libexec.install Dir["*"]
    (bin/"shipyard").write <<~SH
      #!/bin/bash
      export PATH="$PATH:#{HOMEBREW_PREFIX}/bin:#{HOMEBREW_PREFIX}/sbin:$HOME/.local/bin"
      exec "#{formula_opt_bin("python@3")}/python3" "#{opt_libexec}/shipyard.py" "$@"
    SH
  end

  service do
    run opt_bin/"shipyard"
    run_at_load true
    keep_alive true
    log_path var/"log/shipyard.out.log"
    error_log_path var/"log/shipyard.err.log"
  end

  test do
    assert_match "Shipyard #{version}", shell_output("#{bin}/shipyard --version")
  end
end
