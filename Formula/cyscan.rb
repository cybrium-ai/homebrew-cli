class Cyscan < Formula
  desc     "Cybrium Scan — fast multi-language SAST engine"
  homepage "https://github.com/cybrium-ai/cyscan"
  license  "Apache-2.0"
  version  "1.2.6"

  on_macos do
    on_arm do
      url    "https://github.com/cybrium-ai/cyscan/releases/download/v1.2.6/cyscan_1.2.6_aarch64-apple-darwin.tar.gz"
      sha256 "92c131b025e5c8e63566b8649ae286f3e7136ff575ad9cd2ca642a989db9cce2"
    end
    on_intel do
      url    "https://github.com/cybrium-ai/cyscan/releases/download/v1.2.6/cyscan_1.2.6_x86_64-apple-darwin.tar.gz"
      sha256 "3f441d484fd46d49fc29ce7e2cf0d1adf257ada9524a0838fff9e38880dacafc"
    end
  end

  on_linux do
    on_arm do
      url    "https://github.com/cybrium-ai/cyscan/releases/download/v1.2.6/cyscan_1.2.6_aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1dda6888894b1966caf22b55b784baf2ec3e6a5a8463b466e4f90ad7b093134d"
    end
    on_intel do
      url    "https://github.com/cybrium-ai/cyscan/releases/download/v1.2.6/cyscan_1.2.6_x86_64-unknown-linux-gnu.tar.gz"
      sha256 "10236bf0c3bad645b90be184816fb54aac5343444bc3cf35c977b5883b0828ff"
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
