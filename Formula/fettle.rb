class Fettle < Formula
  desc "Agentless configuration management with its own typed, total language"
  homepage "https://fettleops.sh"
  license "ISC"
  version "0.0.6"

  # macOS arm64 only: the executable links nothing but the system libraries, so it needs no
  # runtime or data files of its own.
  depends_on arch: :arm64
  depends_on :macos

  url "https://github.com/fettleops/fettle/releases/download/v#{version}/fettle-#{version}-darwin-arm64.tar.gz"
  sha256 "d85855d51f92f0f69161f84593b7601a26f3f4ec756b3eba988c93e725de4a3b"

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
