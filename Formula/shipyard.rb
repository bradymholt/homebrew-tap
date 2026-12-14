class Shipyard < Formula
  desc "Local dashboard for your Git branches and GitHub pull requests"
  homepage "https://github.com/bradymholt/shipyard"
  url "https://github.com/bradymholt/shipyard/archive/refs/tags/v1.0.5.tar.gz"
  sha256 "2d6cfbf74d8cda8f084f1376a0718faedeead6422f7cc3fec152a86edffb4d4c"
  license "MIT"
  revision 1

  depends_on "gh"
  depends_on "python@3"

  def install
    libexec.install Dir["*"]
    launcher = <<~SH
      #!/bin/bash
      export PATH="$PATH:#{HOMEBREW_PREFIX}/bin:#{HOMEBREW_PREFIX}/sbin:$HOME/.local/bin"
      exec "#{formula_opt_bin("python@3")}/python3" "#{opt_libexec}/shipyard.py" "$@"
    SH
    (bin/"shipyard").write launcher

    # Background items in System Settings take their name and icon from the app the
    # service's program lives in, so the service runs the same launcher from an app.
    if OS.mac?
      app = prefix/"Shipyard.app/Contents"
      (app/"MacOS/Shipyard").write launcher
      chmod 0755, app/"MacOS/Shipyard"
      (app/"Resources").mkpath
      system "sips", "-s", "format", "icns", libexec/"icons/icon-512.png",
             "--out", app/"Resources/Shipyard.icns"
      (app/"Info.plist").write <<~XML
        <?xml version="1.0" encoding="UTF-8"?>
        <!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
        <plist version="1.0">
        <dict>
          <key>CFBundleName</key><string>Shipyard</string>
          <key>CFBundleIdentifier</key><string>sh.brew.shipyard</string>
          <key>CFBundleExecutable</key><string>Shipyard</string>
          <key>CFBundleIconFile</key><string>Shipyard</string>
          <key>CFBundlePackageType</key><string>APPL</string>
          <key>CFBundleShortVersionString</key><string>#{version}</string>
          <key>LSUIElement</key><true/>
        </dict>
        </plist>
      XML
    end
  end

  service do
    run macos: opt_prefix/"Shipyard.app/Contents/MacOS/Shipyard", linux: opt_bin/"shipyard"
    run_at_load true
    keep_alive true
    log_path var/"log/shipyard.out.log"
    error_log_path var/"log/shipyard.err.log"
  end

  test do
    assert_match "Shipyard #{version}", shell_output("#{bin}/shipyard --version")
  end
end
