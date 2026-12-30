class Statecraft < Formula
  desc "CLI and local sync daemon for Statecraft"
  homepage "https://statecraftapp.com/"
  version "3.6.1"
  license "MIT"

  livecheck do
    url "https://github.com/statecraftapp/statecraft/releases/latest"
    strategy :github_latest
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/statecraftapp/statecraft/releases/download/v#{version}/statecraft-darwin-arm64.tar.gz"
      sha256 "889c7b65265efa350319e70cd2dd2090cfb8775cfc0a16941d5523d633104549"
    else
      url "https://github.com/statecraftapp/statecraft/releases/download/v#{version}/statecraft-darwin-x64.tar.gz"
      sha256 "db986fa6e22bb67658cf3f4e6bb74dfdad5fe88c34d2341a1773e47b18ef1fb3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/statecraftapp/statecraft/releases/download/v#{version}/statecraft-linux-arm64.tar.gz"
      sha256 "465e2fef36e327bd7a0e4615fd74bf6959c3b566605971a5f7ae77aaeec78f58"
    else
      url "https://github.com/statecraftapp/statecraft/releases/download/v#{version}/statecraft-linux-x86_64.tar.gz"
      sha256 "14cb0822263122696c0f0a0b08206f93dcedfacdc7129a368b8702c9958d63dc"
    end
  end

  conflicts_with cask: "statecraft", because: "the Statecraft desktop app cask already bundles the `statecraft` CLI"

  def install
    libexec.install "statecraft", "local"
    bin.install_symlink libexec/"statecraft"
  end

  def caveats
    <<~EOS
      `statecraft local start` requires Node.js 22.13+ (22.13+, 24, or 26) on your PATH.
      On Linux, prebuilt binaries require glibc 2.35 or newer (Ubuntu 22.04+, Debian Bookworm+).

      If you want the macOS desktop app (which bundles both Node.js and the CLI), install the cask instead:
        brew install --cask statecraftapp/tap/statecraft
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/statecraft --version")
    assert_predicate libexec/"local/stack.mjs", :exist?
    assert_predicate libexec/"local/manifest.json", :exist?
    system bin/"statecraft", "local", "status"
  end
end
