class Cyscan < Formula
  desc     "Cybrium Scan — fast multi-language SAST engine"
  homepage "https://github.com/cybrium-ai/cyscan"
  license  "Apache-2.0"
  version  "1.2.4"

  on_macos do
    on_arm do
      url    "https://github.com/cybrium-ai/cyscan/releases/download/v1.2.4/cyscan_1.2.4_aarch64-apple-darwin.tar.gz"
      sha256 "50a2e2e5ffcac1e28cc55d98d5c129ba46fef09c2280ac5eaed222d884189352"
    end
    on_intel do
      url    "https://github.com/cybrium-ai/cyscan/releases/download/v1.2.4/cyscan_1.2.4_x86_64-apple-darwin.tar.gz"
      sha256 "e95a6b3e271c6745ed175b88bcd02e9ee1986918c412cca413a915e365af255c"
    end
  end

  on_linux do
    on_arm do
      url    "https://github.com/cybrium-ai/cyscan/releases/download/v1.2.4/cyscan_1.2.4_aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9116b04748352e10e7aebb132b92be5c4766ba2997a60d85267c2d7359ad91d9"
    end
    on_intel do
      url    "https://github.com/cybrium-ai/cyscan/releases/download/v1.2.4/cyscan_1.2.4_x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4be2e6b5619c5fea3682ad56dc010c038acfe6bfe52084cf32034c34cc521800"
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
