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
      url "https://github.com/AndrewDryga/coop/releases/download/v18.1.0/coop_18.1.0_darwin_arm64.tar.gz"
      sha256 "ed0bb215ba089b7b648843fc504917c49e31787607578f828808bedb51e4ec85"
    end
    on_intel do
      url "https://github.com/AndrewDryga/coop/releases/download/v18.1.0/coop_18.1.0_darwin_amd64.tar.gz"
      sha256 "8270f6063497f8366fa8ad3803caa97eb99380a12de07dcea512ac00869e113d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/AndrewDryga/coop/releases/download/v18.1.0/coop_18.1.0_linux_arm64.tar.gz"
      sha256 "76cfe7790a4520c37cf3129150ebeba1607d00c038776a0b964937062e73777d"
    end
    on_intel do
      url "https://github.com/AndrewDryga/coop/releases/download/v18.1.0/coop_18.1.0_linux_amd64.tar.gz"
      sha256 "e34a8fb49bdc98a1f02df0d35dd9d97f69c56f7a352103e8bc3a8314dfae009a"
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
