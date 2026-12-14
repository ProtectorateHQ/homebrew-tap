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
      url "https://github.com/AndrewDryga/coop/releases/download/v17.0.0/coop_17.0.0_darwin_arm64.tar.gz"
      sha256 "06098ae7e4308c4106e456eaade85ab86eed5f44753f3d5458cc7837f0e5de0e"
    end
    on_intel do
      url "https://github.com/AndrewDryga/coop/releases/download/v17.0.0/coop_17.0.0_darwin_amd64.tar.gz"
      sha256 "980038d11b8ad37740c51478e640d5bdb3178291d3622a1dbf45600c1c867433"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/AndrewDryga/coop/releases/download/v17.0.0/coop_17.0.0_linux_arm64.tar.gz"
      sha256 "173a2e5244a8617fbc2ac3feef96eefefe6c5ef6e8cd353486434e5c89aa56f1"
    end
    on_intel do
      url "https://github.com/AndrewDryga/coop/releases/download/v17.0.0/coop_17.0.0_linux_amd64.tar.gz"
      sha256 "155c70c915ba6bedadb9add236c7383f54a6092935e6c9ce42d8c49f59cc3908"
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
      coop needs Git and Docker. Build the box image and test it:
        coop build --egress open && coop doctor

      The coop-app cask also links coop. Install one of the two.
    EOS
  end

  test do
    assert_equal "coop #{version}", shell_output("#{bin}/coop version").strip
  end
end
