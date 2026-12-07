# Homebrew formula for Rhei (`brew install rhei-team/tap/rhei`).
# Installs prebuilt native `rhei` and `rheid` binaries from https://rhei.team/releases/.
class Rhei < Formula
  desc "Local-first context and Dream engine for coding agents"
  homepage "https://rhei.team"
  version "0.2.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://rhei.team/releases/v#{version}/rhei-aarch64-apple-darwin.tar.gz"
      sha256 "532bc4d3c693d1aa72072ab4de22c2224e64a3d6e94a4f20c06fe650f71203f2"
    end
    on_intel do
      url "https://rhei.team/releases/v#{version}/rhei-x86_64-apple-darwin.tar.gz"
      sha256 "67904ccab9b7a0b03e7879b1f1c00e4b1fe19c567601d58e839d5a3408460040"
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
