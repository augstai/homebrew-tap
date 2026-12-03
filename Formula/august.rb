class August < Formula
  desc "August Cyber defensive security CLI: API/GraphQL/MCP discovery, BYOK autonomous testing, PQC readiness CBOM, auto-patching, and SARIF CI gates"
  homepage "https://august.so"
  version "0.6.3"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/augstai/august-cli/releases/download/v0.6.3/august-aarch64-apple-darwin.tar.gz"
      sha256 "f31e490b82fcf69aeee505312ba18fbdd0f4877c699aa79812ae3d9d9926aedf"
    else
      url "https://github.com/augstai/august-cli/releases/download/v0.6.3/august-x86_64-apple-darwin.tar.gz"
      sha256 "995cfeaa61008958f133f13471a0093f4d22316fab4e7e803d2c980c749f60c8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/augstai/august-cli/releases/download/v0.6.3/august-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f6432f4f41367ff19b8b7cc70852fa041a1572c36162150a0cbcef6711873648"
    else
      url "https://github.com/augstai/august-cli/releases/download/v0.6.3/august-x86_64-unknown-linux-musl.tar.gz"
      sha256 "714740c2e951ac36687ad833d509b68cfdc24d26a6b251768ac8c25ceed67fcb"
    end
  end

  def install
    bin.install "august"
  end

  test do
    assert_match "august 0.6.3", shell_output("#{bin}/august --version")
  end
end
