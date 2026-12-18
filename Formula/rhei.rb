# Homebrew formula for Rhei (`brew install rhei-team/tap/rhei`).
# Installs prebuilt native `rhei` and `rheid` binaries from https://downloads.rhei.team/releases/.
class Rhei < Formula
  desc "Local-first context and Dream engine for coding agents"
  homepage "https://rhei.team"
  version "0.3.3"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://downloads.rhei.team/releases/v#{version}/rhei-aarch64-apple-darwin.tar.gz"
      sha256 "d361b68c57c8fbe1d36522df53e198e36ae1127f5929413ad5b6a21362c42462"
    end
    on_intel do
      url "https://downloads.rhei.team/releases/v#{version}/rhei-x86_64-apple-darwin.tar.gz"
      sha256 "cd6aacc176a6c7333ce47221a5f11282e2e3ffe904896cb418b50b43ae40ef23"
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
