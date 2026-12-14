class Ferrum < Formula
  desc "Production-grade LLM inference in Rust for Apple Silicon and Linux CPU"
  homepage "https://github.com/sizzlecar/ferrum-infer-rs"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/sizzlecar/ferrum-infer-rs/releases/download/v0.22.0/ferrum-macos-aarch64.tar.gz"
      sha256 "996f75342c2a5e007123bdbdd7c70dc1a6ae5b7aaf657931617a3dcdb17198ae"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/sizzlecar/ferrum-infer-rs/releases/download/v0.22.0/ferrum-linux-x86_64.tar.gz"
      sha256 "d441b97bda49f084d3efecc5a3229a63913cb9ce95e360812a68644be92822ed"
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
