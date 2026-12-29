class Statecraft < Formula
  desc "CLI and local sync daemon for Statecraft"
  homepage "https://statecraftapp.com/"
  version "3.5.0"
  license "MIT"

  livecheck do
    url "https://github.com/statecraftapp/statecraft/releases/latest"
    strategy :github_latest
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/statecraftapp/statecraft/releases/download/v#{version}/statecraft-darwin-arm64.tar.gz"
      sha256 "2757f1a00b883ebc2a81c9adb6a733ae666c25b3bf95c94f7f53e49f71dee72a"
    else
      url "https://github.com/statecraftapp/statecraft/releases/download/v#{version}/statecraft-darwin-x64.tar.gz"
      sha256 "a081615142b7ff1d37fe4079455d616b01e93ef2d2ad01e6c2b0a6b1e8710e00"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/statecraftapp/statecraft/releases/download/v#{version}/statecraft-linux-arm64.tar.gz"
      sha256 "59396b03ae49cb0b76b3778fc234f7d318a26a84c3afdb936109ef779f5e11e4"
    else
      url "https://github.com/statecraftapp/statecraft/releases/download/v#{version}/statecraft-linux-x86_64.tar.gz"
      sha256 "f05ad8b72f9579d86a96b9153e559fb5ca5919cd593a5d08adff231619997a3e"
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
