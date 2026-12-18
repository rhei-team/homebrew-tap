# Homebrew formula for Rhei (`brew install rhei-team/tap/rhei`).
# Installs prebuilt native `rhei` and `rheid` binaries from https://downloads.rhei.team/releases/.
class Rhei < Formula
  desc "Local-first context and Dream engine for coding agents"
  homepage "https://rhei.team"
  version "0.3.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://downloads.rhei.team/releases/v#{version}/rhei-aarch64-apple-darwin.tar.gz"
      sha256 "1272a42548ef5d9938119046001222a1f5d31fc0710c48a4a3b8291a7d12e219"
    end
    on_intel do
      url "https://downloads.rhei.team/releases/v#{version}/rhei-x86_64-apple-darwin.tar.gz"
      sha256 "650f894328749fdc999e8df5666eedeab86157a6b9347b13c292bcbb29e218c3"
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
