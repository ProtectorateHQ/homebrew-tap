class Coop < Formula
  desc "Run coding agents in parallel, each in its own sandbox"
  homepage "https://coop.dryga.com/"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/AndrewDryga/coop/releases/download/v20.0.3/coop_20.0.3_darwin_arm64.tar.gz"
      sha256 "182d7f971c98b91631bc6c7ee3b3def16f0fde997b3201d9a8a9e03e3d1143a8"
    end
    on_intel do
      url "https://github.com/AndrewDryga/coop/releases/download/v20.0.3/coop_20.0.3_darwin_amd64.tar.gz"
      sha256 "ad2b98bba8bee7cace7a5bd1302515d11f24be88d3d40b87b952e1ab262702ec"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/AndrewDryga/coop/releases/download/v20.0.3/coop_20.0.3_linux_arm64.tar.gz"
      sha256 "056f7b3018ff03fff3201d3cd772fe978070b71a0516afa63f3672668207328d"
    end
    on_intel do
      url "https://github.com/AndrewDryga/coop/releases/download/v20.0.3/coop_20.0.3_linux_amd64.tar.gz"
      sha256 "eaa0a42551554f0a13a65e33e8e18bfdecb8fe030cd3d2809b040cb216442dc5"
    end
  end

  def install
    bin.install "coop"
    man1.install "docs/man/coop.1"
    bash_completion.install "completions/coop.bash" => "coop"
    zsh_completion.install "completions/_coop"
  end

  def caveats
    <<~EOS
      coop needs Git and a container runtime. For Docker, run
        coop build --egress open && coop doctor

      On Apple silicon with macOS 26 or later, you can use Apple Container
      1.7.1 or a newer 1.x release. Start it and run
        export COOP_RUNTIME=container
        coop net setup && coop doctor

      The coop-app cask also links coop. Install one of the two.
    EOS
  end

  test do
    assert_equal "coop #{version}", shell_output("#{bin}/coop version").strip
  end
end
