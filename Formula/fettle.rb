class Fettle < Formula
  desc "Agentless configuration management with its own typed, total language"
  homepage "https://fettleops.sh"
  version "0.0.1"

  # macOS arm64 only: the executable links nothing but the system libraries, so it needs no
  # runtime or data files of its own.
  depends_on arch: :arm64
  depends_on :macos

  url "https://github.com/fettleops/fettle/releases/download/v#{version}/fettle-#{version}-darwin-arm64.tar.gz"
  sha256 "5001c863d47ad58e28b12e1b03604d186d60008e6a051ab3cf6c72acb3471b43"

  def install
    # The tarball holds fettle-<version>/fettle; brew unpacks into that directory.
    bin.install "fettle"
  end

  test do
    assert_match "fettle #{version}", shell_output("#{bin}/fettle --version")
    (testpath/"site/main.fettle").write <<~EOS
      role motd()
        file "/etc/motd"
          content = "managed by fettle\\n"
    EOS
    assert_match "1 file, 0 hosts", shell_output("#{bin}/fettle check #{testpath}/site")
    system bin/"fettle", "fmt", "--check", testpath/"site"
  end
end
