class August < Formula
  desc "August Cyber defensive security CLI: API/GraphQL/MCP discovery, BYOK autonomous testing, auto-patching, and SARIF CI gates"
  homepage "https://august.so"
  version "0.6.1"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://api.august.so/releases/cli/v0.6.1/august-aarch64-apple-darwin.tar.gz"
      sha256 "bf80945ccd4aebebd9d228efcde6b5fae306e31ef3b79150afe5550b563acb8c"
    else
      url "https://api.august.so/releases/cli/v0.6.1/august-x86_64-apple-darwin.tar.gz"
      sha256 "1c9368781a9c89cf2ded7f950e7c612d581731ff0d148a077a05956e11018f20"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://api.august.so/releases/cli/v0.6.1/august-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b732853eeeaa94166c00267a4132e05079d7455494e8bf2d24c62477d54ba7c8"
    else
      url "https://api.august.so/releases/cli/v0.6.1/august-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e39283b2c8fbc2ebf844b0e9ce77fa3d26e445554b55e7d5cea94960dc37143a"
    end
  end

  def install
    bin.install "august"
  end

  test do
    assert_match "august 0.6.1", shell_output("#{bin}/august --version")
  end
end
