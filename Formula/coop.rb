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
      url "https://github.com/AndrewDryga/coop/releases/download/v20.0.1/coop_20.0.1_darwin_arm64.tar.gz"
      sha256 "a5f0f11afab9aafbfe80d1cfae1f1ea2d8fb43622de0e2f360c7acdbf27eb0ad"
    end
    on_intel do
      url "https://github.com/AndrewDryga/coop/releases/download/v20.0.1/coop_20.0.1_darwin_amd64.tar.gz"
      sha256 "f008add5816e56af499fb180355469c8046a84920f4bf6b1626472cf42deafd8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/AndrewDryga/coop/releases/download/v20.0.1/coop_20.0.1_linux_arm64.tar.gz"
      sha256 "14f8461889498746fe5bc875e8fa492678d46be0bbf7e54215d5a7f96684a749"
    end
    on_intel do
      url "https://github.com/AndrewDryga/coop/releases/download/v20.0.1/coop_20.0.1_linux_amd64.tar.gz"
      sha256 "fdef625c8cc7281ab8d6f993b6488799fbc20e48ca77b6b575b55c0a7abc3b36"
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
