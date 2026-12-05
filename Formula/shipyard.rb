class Shipyard < Formula
  desc "Local dashboard for your Git branches and GitHub pull requests"
  homepage "https://github.com/bradymholt/shipyard"
  url "https://github.com/bradymholt/shipyard/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "d1a1fbc81dfdfcbcddd1ca7e3ecdfc72f3456fe9cf768acf01f167e5afc0b67c"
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
