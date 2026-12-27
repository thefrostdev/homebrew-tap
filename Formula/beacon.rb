class Beacon < Formula
  desc "Free offline firewall for AI agents and MCP tool calls"
  homepage "https://beaconfirewall.com"
  version "0.19.1"
  license :cannot_represent

  on_linux do
    on_intel do
      url "https://github.com/thefrostdev/beacon/releases/download/v0.19.1/beacon-v0.19.1-linux-x86_64.tar.gz"
      sha256 "820ab181f5431926dc1aa007c34b3890b6ef78567c2deeff7ed16f3cc923d2e4"
    end

    on_arm do
      url "https://github.com/thefrostdev/beacon/releases/download/v0.19.1/beacon-v0.19.1-linux-aarch64.tar.gz"
      sha256 "ea7e8e4c90bf922574c42b5a714831fdd188d0345832c2fc0996430ba665f12f"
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
