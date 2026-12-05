class Shipyard < Formula
  desc "Local dashboard for your Git branches and GitHub pull requests"
  homepage "https://github.com/bradymholt/shipyard"
  url "https://github.com/bradymholt/shipyard/archive/refs/tags/v1.0.1.tar.gz"
  sha256 "75fb7c94f8afc0b50b74a9feceed5aa32c55047d06c34a6f29444fff9c966417"
  license "MIT"

  depends_on "python@3"

  def install
    libexec.install Dir["*"]
    (bin/"shipyard").write <<~SH
      #!/bin/bash
      exec "#{Formula["python@3"].opt_bin}/python3" "#{libexec}/shipyard.py" "$@"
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
