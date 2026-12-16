class Ferrum < Formula
  desc "Production-grade LLM inference in Rust for Apple Silicon and Linux CPU"
  homepage "https://github.com/sizzlecar/ferrum-infer-rs"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/sizzlecar/ferrum-infer-rs/releases/download/v0.23.1/ferrum-macos-aarch64.tar.gz"
      sha256 "3793e399795edea259c2f6f60703178054c54556c9dc7c001600a5c1e46575a2"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/sizzlecar/ferrum-infer-rs/releases/download/v0.23.1/ferrum-linux-x86_64.tar.gz"
      sha256 "300eaabc6c1a019039b71bc80d26f06d9ab9ddf1804b27499eadb07ffdeb5e1d"
    end
  end

  conflicts_with "ferrum-cuda", because: "both install the ferrum binary"

  def install
    bin.install "ferrum"
    doc.install "README.md"
  end

  test do
    assert_match "ferrum #{version}", shell_output("#{bin}/ferrum --version")
    assert_match "serve", shell_output("#{bin}/ferrum serve --help")
  end
end
