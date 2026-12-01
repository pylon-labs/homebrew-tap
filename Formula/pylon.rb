class Pylon < Formula
  desc "Command-line interface for the Pylon API"
  homepage "https://github.com/pylon-labs/pylon-cli"
  version "0.1.2"
  license all_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/pylon-labs/pylon-cli/releases/download/v#{version}/pylon-aarch64-apple-darwin.tar.gz"
      sha256 "87e959df2ffc2b40970b396f4e9e1ce524b936817583d1f3044f4c77c00036a1"
    end
    on_intel do
      url "https://github.com/pylon-labs/pylon-cli/releases/download/v#{version}/pylon-x86_64-apple-darwin.tar.gz"
      sha256 "173e62613fb86e0cd90f0f536b07c5053ce3127d67ff08eb8bab52bb66260239"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pylon-labs/pylon-cli/releases/download/v#{version}/pylon-aarch64-unknown-linux-musl.tar.gz"
      sha256 "84460bf6506e1147726fe474983119aa593cccbd53a468d10d792a1361e7780d"
    end
    on_intel do
      url "https://github.com/pylon-labs/pylon-cli/releases/download/v#{version}/pylon-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6b575ebe7f7f50f4bdb23eba21e75dbf7dad6360c221a4fda68039c26274e7c5"
    end
  end

  def install
    bin.install "pylon"
  end

  test do
    assert_match "pylon #{version}", shell_output("#{bin}/pylon --version")
  end
end
