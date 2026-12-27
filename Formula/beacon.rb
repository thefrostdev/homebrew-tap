class Beacon < Formula
  desc "Free offline firewall for AI agents and MCP tool calls"
  homepage "https://beaconfirewall.com"
  version "0.19.2"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/thefrostdev/beacon/releases/download/v0.19.2/beacon-v0.19.2-macos-aarch64.tar.gz"
      sha256 "933b825836020f68b3b297783a25888c1e843c241a642d248f03fee668109d15"
    end

    on_intel do
      url "https://github.com/thefrostdev/beacon/releases/download/v0.19.2/beacon-v0.19.2-macos-x86_64.tar.gz"
      sha256 "45942f4440e646931678e538efd7bd63b76669f935caf49c6f4246c2a632d17d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/thefrostdev/beacon/releases/download/v0.19.2/beacon-v0.19.2-linux-x86_64.tar.gz"
      sha256 "f109ec59339116c7c6861a51cb181937d73c99fd219d4a3946a127fa27ede041"
    end

    on_arm do
      url "https://github.com/thefrostdev/beacon/releases/download/v0.19.2/beacon-v0.19.2-linux-aarch64.tar.gz"
      sha256 "aa3712981b57dbc571a891bf2be397ecffc4280f35153d4639d4d3f0282b6478"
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
