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
      url "https://github.com/AndrewDryga/coop/releases/download/v19.0.0/coop_19.0.0_darwin_arm64.tar.gz"
      sha256 "02f184c3bf4e42bc1523b8e2bb65bc696d526b8ce23b06705ab516ff7a6ce1c6"
    end
    on_intel do
      url "https://github.com/AndrewDryga/coop/releases/download/v19.0.0/coop_19.0.0_darwin_amd64.tar.gz"
      sha256 "b9b5f545d663b3b30a0f7c7c92bb0569c847c7936d79a5786ad648ac92994561"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/AndrewDryga/coop/releases/download/v19.0.0/coop_19.0.0_linux_arm64.tar.gz"
      sha256 "3fcff3e06b143c1a71fbb01a96a5956a39c839c5069b853568a671ab40199914"
    end
    on_intel do
      url "https://github.com/AndrewDryga/coop/releases/download/v19.0.0/coop_19.0.0_linux_amd64.tar.gz"
      sha256 "ab406d4d3a339b4cfde5ffad81dc77e461afc5f67ca05c28d4cbd6604f4e20b4"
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
