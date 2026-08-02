class Mnt < Formula
  desc "Local network traffic observer with map-based marker analysis"
  homepage "https://github.com/gressdave58/mnt"
  url "https://github.com/gressdave58/mnt/archive/refs/tags/v0.1.0.tar.gz"
  version "0.1.0"
  license "MIT"

  depends_on "go" => :build
  depends_on "nmap" => :recommended

  def install
    # Build the executable in the standard Homebrew prefix.
    system "go", "build", "-o", bin/"mnt", "."

    # MNT serves these files at runtime using paths relative to its prefix.
    (share/"mnt").install "html", "css", "js", "icons", "ispIcons", "config"
    (var/"lib/mnt").mkpath
    (var/"log/mnt").mkpath
  end

  def post_install
    (var/"lib/mnt/cache").mkpath
    (var/"lib/mnt/logs").mkpath
    (var/"lib/mnt/scans").mkpath
  end

  service do
    run [opt_bin/"mnt"]
    keep_alive true
    working_dir var/"lib/mnt"
    log_path var/"log/mnt/mnt.log"
    error_log_path var/"log/mnt/mnt.error.log"
  end

  test do
    assert_predicate bin/"mnt", :exist?
  end
end
