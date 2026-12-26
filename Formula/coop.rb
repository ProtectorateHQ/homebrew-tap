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
      url "https://github.com/AndrewDryga/coop/releases/download/v20.0.5/coop_20.0.5_darwin_arm64.tar.gz"
      sha256 "2dcda16c52da020c25790cf8c51a897202b01e22053e7270a828e7089d86db75"
    end
    on_intel do
      url "https://github.com/AndrewDryga/coop/releases/download/v20.0.5/coop_20.0.5_darwin_amd64.tar.gz"
      sha256 "d2112d50626020eb0eed40e2d2ff91fa98f7bc506c3cf3be27fca7a3d381bff0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/AndrewDryga/coop/releases/download/v20.0.5/coop_20.0.5_linux_arm64.tar.gz"
      sha256 "108d9b0d1fb5ea2a4838762777a8a64a21592d6f52370e2780b1a8687cf1eca2"
    end
    on_intel do
      url "https://github.com/AndrewDryga/coop/releases/download/v20.0.5/coop_20.0.5_linux_amd64.tar.gz"
      sha256 "428112d2f6ada5ad81db0168f621c015716ab5a921e70b7924724696896bade7"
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
