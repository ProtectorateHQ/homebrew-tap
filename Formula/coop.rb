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
      url "https://github.com/AndrewDryga/coop/releases/download/v18.2.0/coop_18.2.0_darwin_arm64.tar.gz"
      sha256 "82d7bf219030232ba1c24aed1a2e7db457f5eee39d5c647de2624cfdf6e5c5d6"
    end
    on_intel do
      url "https://github.com/AndrewDryga/coop/releases/download/v18.2.0/coop_18.2.0_darwin_amd64.tar.gz"
      sha256 "24068fb11dec7acb7a45b7d8f4e88ba4dee965eb6516ed32d8101099004d7375"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/AndrewDryga/coop/releases/download/v18.2.0/coop_18.2.0_linux_arm64.tar.gz"
      sha256 "f40390fc63ee284d91d625920735dfaa4ac07a5dbe014e0d27f794633f7ce902"
    end
    on_intel do
      url "https://github.com/AndrewDryga/coop/releases/download/v18.2.0/coop_18.2.0_linux_amd64.tar.gz"
      sha256 "0931b431423fd03e16bd28e6cea422b490334ae9d1c2e9268983cbf8430473d6"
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
