# Homebrew formula for Rhei (`brew install rhei-team/tap/rhei`).
# Installs prebuilt native `rhei` and `rheid` binaries from https://downloads.rhei.team/releases/.
class Rhei < Formula
  desc "Local-first context and Dream engine for coding agents"
  homepage "https://rhei.team"
  version "0.4.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://downloads.rhei.team/releases/v#{version}/rhei-aarch64-apple-darwin.tar.gz"
      sha256 "ca1b2c454635c99f2a609b3c868f39fc7f1dd0f7a64ab3479e6090bf17f4f7c9"
    end
    on_intel do
      url "https://downloads.rhei.team/releases/v#{version}/rhei-x86_64-apple-darwin.tar.gz"
      sha256 "dc352f2facf59eff5e2f5d5d4a3f85de5bda77fdf5da561e36f2f0434c910177"
    end
  end

  def install
    bin.install "rhei", "rheid"
  end

  def caveats
    <<~EOS
      Wire Rhei MCP + passive hooks for your coding agents:
        rhei setup

      Start the local background daemon:
        brew services start rhei
    EOS
  end

  service do
    run [opt_bin/"rheid"]
    keep_alive true
    process_type :background
    log_path var/"log/rheid.log"
    error_log_path var/"log/rheid.log"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rhei --version")
    assert_path_exists bin/"rheid"
  end
end
