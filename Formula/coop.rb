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
      url "https://github.com/AndrewDryga/coop/releases/download/v20.0.4/coop_20.0.4_darwin_arm64.tar.gz"
      sha256 "2a7c4e78f659a4b3272616a3cf18c0a0dd2569d94c5225aa1770da0326d0ceab"
    end
    on_intel do
      url "https://github.com/AndrewDryga/coop/releases/download/v20.0.4/coop_20.0.4_darwin_amd64.tar.gz"
      sha256 "314c89cb010d9a3a6ec8391b293dd494b8e67929da5e866902b08a38d8d76088"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/AndrewDryga/coop/releases/download/v20.0.4/coop_20.0.4_linux_arm64.tar.gz"
      sha256 "96956998b9a1372ae7776126635608fce4d46e6c3e396d7d800602f2c304e7d7"
    end
    on_intel do
      url "https://github.com/AndrewDryga/coop/releases/download/v20.0.4/coop_20.0.4_linux_amd64.tar.gz"
      sha256 "1a5dd4c4debd6079d6837e9abb16faeeb7975566fbc249b2292616beab792641"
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
