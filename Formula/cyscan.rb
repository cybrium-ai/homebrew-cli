class Cyscan < Formula
  desc     "Cybrium Scan — fast multi-language SAST engine"
  homepage "https://github.com/cybrium-ai/cyscan"
  license  "Apache-2.0"
  version  "1.2.7"

  on_macos do
    on_arm do
      url    "https://github.com/cybrium-ai/cyscan/releases/download/v1.2.7/cyscan_1.2.7_aarch64-apple-darwin.tar.gz"
      sha256 "ba87b7cc57d3b9a80f0a67dfc0b3e6d5a4f0e8a0fb93e1ea327dadc216cade00"
    end
    on_intel do
      url    "https://github.com/cybrium-ai/cyscan/releases/download/v1.2.7/cyscan_1.2.7_x86_64-apple-darwin.tar.gz"
      sha256 "62c5fb12d91f0e2125525a1a996f7b7e282e17db8aff09c4f326bca8f1b4c08a"
    end
  end

  on_linux do
    on_arm do
      url    "https://github.com/cybrium-ai/cyscan/releases/download/v1.2.7/cyscan_1.2.7_aarch64-unknown-linux-gnu.tar.gz"
      sha256 "93190bef7bdd303490342e8acf5fc08f0efae50202454cb02c2ef96f57bbd5df"
    end
    on_intel do
      url    "https://github.com/cybrium-ai/cyscan/releases/download/v1.2.7/cyscan_1.2.7_x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0b2158a09647178740b43b2509ad65cbca2ab83232e83bcda1b396a02059c909"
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
