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
      url "https://github.com/AndrewDryga/coop/releases/download/v20.0.2/coop_20.0.2_darwin_arm64.tar.gz"
      sha256 "9464027263dcbb20f50ca8faacf6a343f5068732cf3a469107273eb04e641977"
    end
    on_intel do
      url "https://github.com/AndrewDryga/coop/releases/download/v20.0.2/coop_20.0.2_darwin_amd64.tar.gz"
      sha256 "d6a8af53742ff79375e7d978b3bea5986748a268ac263ddbc2eb3e03d96fd6d1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/AndrewDryga/coop/releases/download/v20.0.2/coop_20.0.2_linux_arm64.tar.gz"
      sha256 "c8747f665b5b822d78c791738d6ddf9c8eabd03e863a8b76f8677e4c46739d29"
    end
    on_intel do
      url "https://github.com/AndrewDryga/coop/releases/download/v20.0.2/coop_20.0.2_linux_amd64.tar.gz"
      sha256 "dc21cab4cfb408e882a27c95086173d151ad0889048debd26ac9d733e5e7a2c7"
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
