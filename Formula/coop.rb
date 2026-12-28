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
      url "https://github.com/AndrewDryga/coop/releases/download/v20.1.0/coop_20.1.0_darwin_arm64.tar.gz"
      sha256 "574ee436368e4937a702d7e4f092cc7eb14f0c9bad01e863f28fa003b71014d5"
    end
    on_intel do
      url "https://github.com/AndrewDryga/coop/releases/download/v20.1.0/coop_20.1.0_darwin_amd64.tar.gz"
      sha256 "b4f7c1fb95d8183bae9638735053f2ff619033f4e181c891432f1422b899ff63"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/AndrewDryga/coop/releases/download/v20.1.0/coop_20.1.0_linux_arm64.tar.gz"
      sha256 "d06eb686bfe183ec696a65e0bb1f5a221f611696a93ffe349a779e36598371a4"
    end
    on_intel do
      url "https://github.com/AndrewDryga/coop/releases/download/v20.1.0/coop_20.1.0_linux_amd64.tar.gz"
      sha256 "2f9ca8250527266de5e00da215579549dda2b5aaea70efe8356fa280bb6c43eb"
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
