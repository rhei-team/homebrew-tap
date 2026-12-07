# Homebrew formula for Rhei (`brew install rhei-team/tap/rhei`).
# Installs prebuilt native `rhei` and `rheid` binaries from https://rhei.team/releases/.
class Rhei < Formula
  desc "Local-first context and Dream engine for coding agents"
  homepage "https://rhei.team"
  version "0.2.5"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://rhei.team/releases/v#{version}/rhei-aarch64-apple-darwin.tar.gz"
      sha256 "656843ce0b23a42e449cc651cf82bf80151bc1beafb6f36619607158d3111648"
    end
    on_intel do
      url "https://rhei.team/releases/v#{version}/rhei-x86_64-apple-darwin.tar.gz"
      sha256 "aacac0a599c58e0c2a673da1a557530d904cb8bd4c4e6cc1f5a8d38dfd917c74"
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
