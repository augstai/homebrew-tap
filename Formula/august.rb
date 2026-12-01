class August < Formula
  desc "August Cyber defensive security CLI: API/GraphQL/MCP discovery, BYOK autonomous testing, auto-patching, and SARIF CI gates"
  homepage "https://august.so"
  version "0.6.2"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://api.august.so/releases/cli/v0.6.2/august-aarch64-apple-darwin.tar.gz"
      sha256 "ac4cb1970cac4cb4f063961ca95eee48727fdb0e5b50c2ab2a18576ffb2bb349"
    else
      url "https://api.august.so/releases/cli/v0.6.2/august-x86_64-apple-darwin.tar.gz"
      sha256 "2b3f1728b54d84a6cf01041c0d1a7061350e2a6804f57e7838884883dab5fe78"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://api.august.so/releases/cli/v0.6.2/august-aarch64-unknown-linux-musl.tar.gz"
      sha256 "1855efb60812108d75949d8d3c1977cb7c30e37c54f4097391372d391ecf2385"
    else
      url "https://api.august.so/releases/cli/v0.6.2/august-x86_64-unknown-linux-musl.tar.gz"
      sha256 "69cb3731194bd5414d0833303f7da37353a45c3bae9a814dd5928ba01649e63c"
    end
  end

  def install
    bin.install "august"
  end

  test do
    assert_match "august 0.6.2", shell_output("#{bin}/august --version")
  end
end
