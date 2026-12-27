class Beacon < Formula
  desc "Free offline firewall for AI agents and MCP tool calls"
  homepage "https://beaconfirewall.com"
  version "0.19.2"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/thefrostdev/beacon/releases/download/v0.19.2/beacon-v0.19.2-macos-aarch64.tar.gz"
      sha256 "d716c9a82481224b4cef6cdbf2ef9f614103059393e110fc174a2560837ad70a"
    end

    on_intel do
      url "https://github.com/thefrostdev/beacon/releases/download/v0.19.2/beacon-v0.19.2-macos-x86_64.tar.gz"
      sha256 "3f28b757d7ef19febcd7a971b445bcac9fe3d1c2c6483a030318a85ee7bbc2f0"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/thefrostdev/beacon/releases/download/v0.19.2/beacon-v0.19.2-linux-x86_64.tar.gz"
      sha256 "12e9e42e17313f48115fc0d7aae2cc36c340dd3e080d04407f4317599a1438d5"
    end

    on_arm do
      url "https://github.com/thefrostdev/beacon/releases/download/v0.19.2/beacon-v0.19.2-linux-aarch64.tar.gz"
      sha256 "681f1e165fbb505087375e7bc021e050df7200fba28231989753ff0d13dba9be"
    end
  end

  def install
    bin.install "beacon-core", "beacon-app"
    prefix.install "LICENSE.txt"
    doc.install "README.txt"
  end

  test do
    assert_match "beacon-core #{version}", shell_output("#{bin}/beacon-core --version")
    assert_match "Beacon #{version}", shell_output("#{bin}/beacon-app --version")
  end
end
