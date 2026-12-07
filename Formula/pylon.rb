class Pylon < Formula
  desc "Command-line interface for the Pylon API"
  homepage "https://github.com/pylon-labs/pylon-cli"
  version "0.1.3"
  license all_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/pylon-labs/pylon-cli/releases/download/v#{version}/pylon-aarch64-apple-darwin.tar.gz"
      sha256 "ab637668d2393557968c0dcc79aab268087ef28214d0e878b0d4b633ac17edda"
    end
    on_intel do
      url "https://github.com/pylon-labs/pylon-cli/releases/download/v#{version}/pylon-x86_64-apple-darwin.tar.gz"
      sha256 "8ea8d1514c53cb7059d7afbb77e39c32f41dd976591e7b1b9aa1822bff8dfb60"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pylon-labs/pylon-cli/releases/download/v#{version}/pylon-aarch64-unknown-linux-musl.tar.gz"
      sha256 "fc070bde2b77ab8f2d787639d1aad57c597ec0629faba1ea2ee6b2a105508ff2"
    end
    on_intel do
      url "https://github.com/pylon-labs/pylon-cli/releases/download/v#{version}/pylon-x86_64-unknown-linux-musl.tar.gz"
      sha256 "54e81f577015c8f2599d43586ee02ebe46a1d1f025db4bddbae7c5376f9f106a"
    end
  end

  def install
    bin.install "pylon"
  end

  test do
    assert_match "pylon #{version}", shell_output("#{bin}/pylon --version")
  end
end
