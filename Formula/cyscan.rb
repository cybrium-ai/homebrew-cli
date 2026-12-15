class Cyscan < Formula
  desc     "Cybrium Scan — fast multi-language SAST engine"
  homepage "https://github.com/cybrium-ai/cyscan"
  license  "Apache-2.0"
  version  "1.2.8"

  on_macos do
    on_arm do
      url    "https://github.com/cybrium-ai/cyscan/releases/download/v1.2.8/cyscan_1.2.8_aarch64-apple-darwin.tar.gz"
      sha256 "40acd55b7549e2d0c7962928e86392ec150ab93021c0b96543282ebdeabe72c8"
    end
    on_intel do
      url    "https://github.com/cybrium-ai/cyscan/releases/download/v1.2.8/cyscan_1.2.8_x86_64-apple-darwin.tar.gz"
      sha256 "5f9fff08d82794f8b61509b0bd6ff1d79bba353fbed4a85725b2d47794c89b2f"
    end
  end

  on_linux do
    on_arm do
      url    "https://github.com/cybrium-ai/cyscan/releases/download/v1.2.8/cyscan_1.2.8_aarch64-unknown-linux-gnu.tar.gz"
      sha256 "fbcf46400631b8c2c70f0cd1c9084d5d99d6b305532af61b01554b2dffc51958"
    end
    on_intel do
      url    "https://github.com/cybrium-ai/cyscan/releases/download/v1.2.8/cyscan_1.2.8_x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c15637c8e64536cab91a9ea474b0d313ca56ccabf1a039f8c48fbf2c3860b544"
    end
  end

  def install
    bin.install "cyscan"
    (prefix/"rules").install Dir["rules/*"]
  end

  test do
    system "#{bin}/cyscan", "--version"
  end
end
