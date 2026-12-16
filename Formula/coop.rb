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
      url "https://github.com/AndrewDryga/coop/releases/download/v18.0.0/coop_18.0.0_darwin_arm64.tar.gz"
      sha256 "89e27ecbc00b95190aea6ef12e84da1cc5251a0097c8ea05c5c73e26951323c4"
    end
    on_intel do
      url "https://github.com/AndrewDryga/coop/releases/download/v18.0.0/coop_18.0.0_darwin_amd64.tar.gz"
      sha256 "f9160cf5d27b1cb94af3088dfd7a45be1e086e88a8d770ada12516d84267d503"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/AndrewDryga/coop/releases/download/v18.0.0/coop_18.0.0_linux_arm64.tar.gz"
      sha256 "49e371c8b2421e085fa1c6c6d744f1288ec848a1565815cbd87a4ce0a5172bda"
    end
    on_intel do
      url "https://github.com/AndrewDryga/coop/releases/download/v18.0.0/coop_18.0.0_linux_amd64.tar.gz"
      sha256 "a72a549af04488088680bcfeb5ccaa31e7e2e21834a7dae029cc4b7e724e0d21"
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
