class Beacon < Formula
  desc "Free offline firewall for AI agents and MCP tool calls"
  homepage "https://beaconfirewall.com"
  version "0.20.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/thefrostdev/beacon/releases/download/v0.20.0/beacon-v0.20.0-macos-aarch64.tar.gz"
      sha256 "3dcc794cab7d5daf48d052b4ff7655e8c76e0b177b877698cbda76e7ff63cd79"
    end

    on_intel do
      url "https://github.com/thefrostdev/beacon/releases/download/v0.20.0/beacon-v0.20.0-macos-x86_64.tar.gz"
      sha256 "e559229d48f8c4eed152e52f3b764872f7304687865bf9d3afd0949b202cc982"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/thefrostdev/beacon/releases/download/v0.20.0/beacon-v0.20.0-linux-x86_64.tar.gz"
      sha256 "cb8d2ca35ff60f5ec6b3948b8bfdb7ff3d58141a5b3ccbc7be19969dfd8a3447"
    end

    on_arm do
      url "https://github.com/thefrostdev/beacon/releases/download/v0.20.0/beacon-v0.20.0-linux-aarch64.tar.gz"
      sha256 "3d03e643eed0a208e8f47f94714e7bed22f9f94bd4f675c700410cc78e5b5358"
    end
  end

  def install
    bin.install "beacon-core", "beacon-app"
    prefix.install "LICENSE.txt"
    doc.install "README.txt"
  end

  test do
    # The v0.20.0 release binaries still report the internal version 0.19.2.
    assert_match "beacon-core 0.19.2 (Beacon v0.19.2", shell_output("#{bin}/beacon-core --version")
    assert_match "Usage: beacon-core", shell_output("#{bin}/beacon-core --help")
    assert_match "Beacon 0.19.2 (desktop app", shell_output("#{bin}/beacon-app --version")
  end
end
