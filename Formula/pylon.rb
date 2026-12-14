class Pylon < Formula
  desc "Command-line interface for the Pylon API"
  homepage "https://github.com/pylon-labs/pylon-cli"
  version "0.1.4"
  license all_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/pylon-labs/pylon-cli/releases/download/v#{version}/pylon-aarch64-apple-darwin.tar.gz"
      sha256 "0be2919945d39de1cb6e77d96de5114e61c5faeeae33064786d52c594d620211"
    end
    on_intel do
      url "https://github.com/pylon-labs/pylon-cli/releases/download/v#{version}/pylon-x86_64-apple-darwin.tar.gz"
      sha256 "2baf481719bedabf5c0f2d73276427940bc256a61cf1553f7b0049c1b783ccd9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pylon-labs/pylon-cli/releases/download/v#{version}/pylon-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ac2d5b5f600359c9161d025de65320323f480e61cc37b5b4108fbe6b721af9db"
    end
    on_intel do
      url "https://github.com/pylon-labs/pylon-cli/releases/download/v#{version}/pylon-x86_64-unknown-linux-musl.tar.gz"
      sha256 "22787319cd1162773f305dc0b351773641939f3df591910866153b84d17fba33"
    end
  end

  def install
    bin.install "pylon"
  end

  test do
    assert_match "pylon #{version}", shell_output("#{bin}/pylon --version")
  end
end
