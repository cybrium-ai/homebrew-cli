class Cyscan < Formula
  desc     "Cybrium Scan — fast multi-language SAST engine"
  homepage "https://github.com/cybrium-ai/cyscan"
  license  "Apache-2.0"
  version  "1.2.5"

  on_macos do
    on_arm do
      url    "https://github.com/cybrium-ai/cyscan/releases/download/v1.2.5/cyscan_1.2.5_aarch64-apple-darwin.tar.gz"
      sha256 "147c9693a9a477b30acb41a5848d3f00b237c338b7f4df303d2520aea72c4602"
    end
    on_intel do
      url    "https://github.com/cybrium-ai/cyscan/releases/download/v1.2.5/cyscan_1.2.5_x86_64-apple-darwin.tar.gz"
      sha256 "b0d3fcdb34088e77a698e1737197a9e33694c9494f817fd78a10b9debc575070"
    end
  end

  on_linux do
    on_arm do
      url    "https://github.com/cybrium-ai/cyscan/releases/download/v1.2.5/cyscan_1.2.5_aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3c8b77251d5983cb483799a3951cbc2862ff1aabccf418ee6088048202c5b66a"
    end
    on_intel do
      url    "https://github.com/cybrium-ai/cyscan/releases/download/v1.2.5/cyscan_1.2.5_x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3de2330257fa270eeb591232d922635e2a532def7cccdcf7819b4ce8dcaab8bb"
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
