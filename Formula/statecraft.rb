class Statecraft < Formula
  desc "CLI and local sync daemon for Statecraft"
  homepage "https://statecraftapp.com/"
  version "3.6.0"
  license "MIT"

  livecheck do
    url "https://github.com/statecraftapp/statecraft/releases/latest"
    strategy :github_latest
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/statecraftapp/statecraft/releases/download/v#{version}/statecraft-darwin-arm64.tar.gz"
      sha256 "cc713a97ad281a1a29e65d8157dd2eb8b990c2509ac24c1f31874a722e10b3bd"
    else
      url "https://github.com/statecraftapp/statecraft/releases/download/v#{version}/statecraft-darwin-x64.tar.gz"
      sha256 "3c99d56a824b84179fad7c43e2daea4ed59accbb3a3b4cd734b82025c19e75fb"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/statecraftapp/statecraft/releases/download/v#{version}/statecraft-linux-arm64.tar.gz"
      sha256 "3234b6a4660df2a83b861a0aa1e09b5ce482d4680fd311d4c3c334806df0f2be"
    else
      url "https://github.com/statecraftapp/statecraft/releases/download/v#{version}/statecraft-linux-x86_64.tar.gz"
      sha256 "70029d29346a095ab064f780f3c094e5d2f268cae601b6cef148152d8ce818a7"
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
