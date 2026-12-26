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
      url "https://github.com/AndrewDryga/coop/releases/download/v20.0.0/coop_20.0.0_darwin_arm64.tar.gz"
      sha256 "a9e64e37015a90f0fbaa70252e637bddaae74fa974241203f7ba74e2bcb39909"
    end
    on_intel do
      url "https://github.com/AndrewDryga/coop/releases/download/v20.0.0/coop_20.0.0_darwin_amd64.tar.gz"
      sha256 "9378cdae1c2819194cda0a1c1b0660c2180cb0ad903eb8972f3c6212989e291d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/AndrewDryga/coop/releases/download/v20.0.0/coop_20.0.0_linux_arm64.tar.gz"
      sha256 "dd451329e364dc5290a6d20a108d1445a5f38f58a729d24a2dcf6d95a0c28ea3"
    end
    on_intel do
      url "https://github.com/AndrewDryga/coop/releases/download/v20.0.0/coop_20.0.0_linux_amd64.tar.gz"
      sha256 "428da03e31d2c8eb45de0e5672474e3b438b4391d600a294fb14425661f9aa9a"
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
