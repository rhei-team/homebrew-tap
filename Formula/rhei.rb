# Homebrew formula for Rhei (`brew install rhei-team/tap/rhei`).
# Installs prebuilt native `rhei` and `rheid` binaries from https://downloads.rhei.team/releases/.
class Rhei < Formula
  desc "Local-first context and Dream engine for coding agents"
  homepage "https://rhei.team"
  version "0.5.4"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://downloads.rhei.team/releases/v#{version}/rhei-aarch64-apple-darwin.tar.gz"
      sha256 "98e087ffc6d8c3c2fd4769eb159928ce2b59274bd870c38ab04536662fd8c664"
    end
    on_intel do
      url "https://downloads.rhei.team/releases/v#{version}/rhei-x86_64-apple-darwin.tar.gz"
      sha256 "34f9f068ad71233d416172d77ace73d1737bafb0e0c95d61a08310111e86a67c"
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
