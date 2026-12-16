class AgrCli < Formula
  desc "CLI for Tencent Cloud Agent Runtime"
  homepage "https://github.com/TencentCloudAgentRuntime/ags-cli"
  license "Apache-2.0"

  bottle do
    root_url "https://ghcr.io/v2/tencentcloudagentruntime/tap"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "0f2e258779bdccbb950935a97b07423847133b30a49a4bc3da5f2b18d2deff6b"
    sha256 cellar: :any_skip_relocation, sequoia:      "8027739df9e2c1e4c9a446004ca74c08210781a854d80abf6f036ab5ae15298c"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "7f0db2d0606d88737b961993dae2f73eb29b6e7484ed514d2c70a107cfb67f0a"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "218c8635825b509c684f49c79c289aa1083bd8f0451810e718553a29a9e53fab"
  end

  on_macos do
    on_arm do
      url "https://github.com/TencentCloudAgentRuntime/ags-cli/releases/download/v0.8.0/agr-0.8.0-darwin-arm64.tar.gz"
      sha256 "f016c9dbc9ab2918d0a8e4ca4a079c79caf776358fdf17378d4f869fe0d197d1"
    end

    on_intel do
      url "https://github.com/TencentCloudAgentRuntime/ags-cli/releases/download/v0.8.0/agr-0.8.0-darwin-amd64.tar.gz"
      sha256 "beec15d2fc0baa72573760de16ce103c71c314b351403324fb38cbaa331b4b22"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/TencentCloudAgentRuntime/ags-cli/releases/download/v0.8.0/agr-0.8.0-linux-arm64.tar.gz"
      sha256 "2a017d5ca839664cd1d1a7e1765ff54179702681769815bced45801d01a7475e"
    end

    on_intel do
      url "https://github.com/TencentCloudAgentRuntime/ags-cli/releases/download/v0.8.0/agr-0.8.0-linux-amd64.tar.gz"
      sha256 "21dd66a1d457e3e9d3353e77f981ce4bcd1c880abda6a1c91744e8bd69ed34d5"
    end
  end

  def install
    bin.install "agr"
  end

  def caveats
    <<~EOS
      AGR CLI is available as `agr`.

      Get started:
        agr --help

      Verify the installed version:
        agr version
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/agr version")
    assert_match '"Name":"instance.create"', shell_output("#{bin}/agr schema instance.create -o json")
  end
end
