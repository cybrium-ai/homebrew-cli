class Cyscan < Formula
  desc     "Cybrium Scan — fast multi-language SAST engine"
  homepage "https://github.com/cybrium-ai/cyscan"
  license  "Apache-2.0"
  version  "1.2.2"

  on_macos do
    on_arm do
      url    "https://github.com/cybrium-ai/cyscan/releases/download/v1.2.2/cyscan_1.2.2_aarch64-apple-darwin.tar.gz"
      sha256 "e698edd3458ba09c503d0127b150ca5eeff4756a330fb5796c880a91a2d4b6b9"
    end
    on_intel do
      url    "https://github.com/cybrium-ai/cyscan/releases/download/v1.2.2/cyscan_1.2.2_x86_64-apple-darwin.tar.gz"
      sha256 "423a940b1a11cbe8d5433265e8f397593ffbc1ab43a663e5aa59ab6844dd870d"
    end
  end

  on_linux do
    on_arm do
      url    "https://github.com/cybrium-ai/cyscan/releases/download/v1.2.2/cyscan_1.2.2_aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ae53a1e0d71ba33e9d2f2dd7c3867aac8c2ea1cb6091ab76fc8c2f6e5f3e5150"
    end
    on_intel do
      url    "https://github.com/cybrium-ai/cyscan/releases/download/v1.2.2/cyscan_1.2.2_x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7873d6bd7d468ff7ca1c9c5af3fdce28a455e6c1d9348c65fe66eade4bc6c57b"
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
