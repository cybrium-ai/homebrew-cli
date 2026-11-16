class Cyscan < Formula
  desc     "Cybrium Scan — fast multi-language SAST engine"
  homepage "https://github.com/cybrium-ai/cyscan"
  license  "Apache-2.0"
  version  "1.2.1"

  on_macos do
    on_arm do
      url    "https://github.com/cybrium-ai/cyscan/releases/download/v1.2.1/cyscan_1.2.1_aarch64-apple-darwin.tar.gz"
      sha256 "6340457843a06d21b3ec080362023688c9beb02ac08443d9a4821703bb797030"
    end
    on_intel do
      url    "https://github.com/cybrium-ai/cyscan/releases/download/v1.2.1/cyscan_1.2.1_x86_64-apple-darwin.tar.gz"
      sha256 "d4409cbfa9fdce5ba8d44a033938c948d36d2a44ae6bf8f3612fdda8e493728c"
    end
  end

  on_linux do
    on_arm do
      url    "https://github.com/cybrium-ai/cyscan/releases/download/v1.2.1/cyscan_1.2.1_aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9f226fbbe93018338adcb4111a62a52996dc6bce6e31a11d4bde7087d05507d3"
    end
    on_intel do
      url    "https://github.com/cybrium-ai/cyscan/releases/download/v1.2.1/cyscan_1.2.1_x86_64-unknown-linux-gnu.tar.gz"
      sha256 "42358878890b975a71589b857e01717d6fed43f4d371a6d6838e058fcb321b73"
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
