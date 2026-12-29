class Pylon < Formula
  desc "Command-line interface for the Pylon API"
  homepage "https://github.com/pylon-labs/pylon-cli"
  version "0.1.6"
  license all_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/pylon-labs/pylon-cli/releases/download/v#{version}/pylon-aarch64-apple-darwin.tar.gz"
      sha256 "3df05b837d96a776c8b18462f8a19f66154c8ccde0d0f5628084bfd92761da62"
    end
    on_intel do
      url "https://github.com/pylon-labs/pylon-cli/releases/download/v#{version}/pylon-x86_64-apple-darwin.tar.gz"
      sha256 "2b50faeb4f9641d86663ef6e428152fab5933058030e94d88df6475b2f37ceaf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pylon-labs/pylon-cli/releases/download/v#{version}/pylon-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5ea9ff771f5dda5adf501fa74f5ab4ce8bb68efae24f69786515b9b61ab43b54"
    end
    on_intel do
      url "https://github.com/pylon-labs/pylon-cli/releases/download/v#{version}/pylon-x86_64-unknown-linux-musl.tar.gz"
      sha256 "589fdae062834ca5058fba1f7e92b8981f985640bb1e6f5f0126448daf9f1cc4"
    end
  end

  def install
    bin.install "pylon"
  end

  test do
    assert_match "pylon #{version}", shell_output("#{bin}/pylon --version")
  end
end
