class Beacon < Formula
  desc "Free offline firewall for AI agents and MCP tool calls"
  homepage "https://beaconfirewall.com"
  version "0.19.4"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/thefrostdev/beacon/releases/download/v0.19.4/beacon-v0.19.4-macos-aarch64.tar.gz"
      sha256 "621d480f4399a611f4fa9165c523766f4628a078f3b9bd6a3b1c5f38afe25f8a"
    end

    on_intel do
      url "https://github.com/thefrostdev/beacon/releases/download/v0.19.4/beacon-v0.19.4-macos-x86_64.tar.gz"
      sha256 "1a544f7faee2a80d4900b0f81741974d365cd2a0bac5401cbcda6382c90ade23"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/thefrostdev/beacon/releases/download/v0.19.4/beacon-v0.19.4-linux-x86_64.tar.gz"
      sha256 "88c2ae4c2d15bf2ba2f70889baf61ef0fa3082eaa8ae4662dee7d7fb4aab35d9"
    end

    on_arm do
      url "https://github.com/thefrostdev/beacon/releases/download/v0.19.4/beacon-v0.19.4-linux-aarch64.tar.gz"
      sha256 "b4cd1c3a75484337f8a03928fa50817bd2186b6904d678b4a71614f24d49c7b6"
    end
  end

  def install
    bin.install "beacon-core", "beacon-app"
    prefix.install "LICENSE.txt"
    doc.install "README.txt"
  end

  test do
    # The v0.19.4 release binaries still report the internal version 0.19.2.
    assert_match "beacon-core 0.19.2 (Beacon v0.19.2", shell_output("#{bin}/beacon-core --version")
    assert_match "Usage: beacon-core", shell_output("#{bin}/beacon-core --help")
    assert_match "Beacon 0.19.2 (desktop app", shell_output("#{bin}/beacon-app --version")
  end
end
