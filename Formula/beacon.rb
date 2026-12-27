class Beacon < Formula
  desc "Free offline firewall for AI agents and MCP tool calls"
  homepage "https://beaconfirewall.com"
  version "0.19.2"
  license :cannot_represent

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

  depends_on :linux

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
