class EmisarMcp < Formula
  desc "MCP bridge and command-line client for Emisar"
  homepage "https://emisar.dev/"
  version "0.19.0"
  license "Apache-2.0"

  # The repository also tags the portal (v*) and the runner (runner-v*).
  livecheck do
    url :stable
    regex(/^mcp-v(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  on_macos do
    on_arm do
      url "https://github.com/AndrewDryga/emisar/releases/download/mcp-v#{version}/emisar-mcp-#{version}-darwin-arm64.tar.gz"
      sha256 "f1a41b7679dc5be272965dc45d9d64f92afa06127bf8d77439ef5629cf5df199"
    end
    on_intel do
      url "https://github.com/AndrewDryga/emisar/releases/download/mcp-v#{version}/emisar-mcp-#{version}-darwin-amd64.tar.gz"
      sha256 "4d749a4df8b36db5d21f86ba6b584b3b8f35a3805456f105d7cfdeac40643e80"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/AndrewDryga/emisar/releases/download/mcp-v#{version}/emisar-mcp-#{version}-linux-arm64.tar.gz"
      sha256 "a017002cc303c900faff257b8fa221da760acad42ef322730d7599cbbeb9184d"
    end
    on_intel do
      url "https://github.com/AndrewDryga/emisar/releases/download/mcp-v#{version}/emisar-mcp-#{version}-linux-amd64.tar.gz"
      sha256 "29962992834213a1944cc2786edce7a289bc3655d3bbb84148ba7d8a437d7610"
    end
  end

  def install
    bin.install "emisar-mcp"
  end

  def caveats
    <<~EOS
      To sign in and configure your MCP clients, run:
        emisar-mcp connect
    EOS
  end

  test do
    assert_equal "emisar-mcp #{version}", shell_output("#{bin}/emisar-mcp --version").strip
  end
end
