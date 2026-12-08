# Homebrew formula for Rhei (`brew install rhei-team/tap/rhei`).
# Installs prebuilt native `rhei` and `rheid` binaries from https://rhei.team/releases/.
class Rhei < Formula
  desc "Local-first context and Dream engine for coding agents"
  homepage "https://rhei.team"
  version "0.2.8"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://rhei.team/releases/v#{version}/rhei-aarch64-apple-darwin.tar.gz"
      sha256 "8fbb3514699bc8a478d464eba875cadbfcb6db1e913876e90ca9f013a34133c4"
    end
    on_intel do
      url "https://rhei.team/releases/v#{version}/rhei-x86_64-apple-darwin.tar.gz"
      sha256 "43cbf900c509f3b68e0a559a5cf4bf0956ccf199112a11750718e45634f50c68"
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
