class Shipyard < Formula
  desc "Local dashboard for your Git branches and GitHub pull requests"
  homepage "https://github.com/bradymholt/shipyard"
  url "https://github.com/bradymholt/shipyard/archive/refs/tags/v1.0.8.tar.gz"
  sha256 "f6338f40ed4ce2bc54435d79043a8090ad93591b286ecd65976104a66419b1cd"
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
