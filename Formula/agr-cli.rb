class AgrCli < Formula
  desc "CLI for Tencent Cloud Agent Runtime"
  homepage "https://github.com/TencentCloudAgentRuntime/ags-cli"
  license "Apache-2.0"

  bottle do
    root_url "https://ghcr.io/v2/tencentcloudagentruntime/tap"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "d2fc8bc3d311c1e7fc5a4acc52dd88c02ce927fd29d66b1d27a44399cfa7af61"
    sha256 cellar: :any_skip_relocation, sequoia:      "4179ae50707a73f17c12ec5aa86a6c7f070630d60361051c5db16789e5d06eb3"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "4760dbd3b1dbe29736907eea3c94a47184989f5de6a669445b508790c86c427a"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "d9d723115d7069091e0af9bd23378e054babcce0eb8cc8771b4f3ee248fb2768"
  end

  on_macos do
    on_arm do
      url "https://github.com/TencentCloudAgentRuntime/ags-cli/releases/download/v0.10.0/agr-0.10.0-darwin-arm64.tar.gz"
      sha256 "c28fa482d5803af9f825029fa19819e6050a9d39155e16a2c0b31a21050d4ecf"
    end

    on_intel do
      url "https://github.com/TencentCloudAgentRuntime/ags-cli/releases/download/v0.10.0/agr-0.10.0-darwin-amd64.tar.gz"
      sha256 "745db5f4784820c75000beaf571f557870d06138cf8f9785d9a4e0996c4a0fcb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/TencentCloudAgentRuntime/ags-cli/releases/download/v0.10.0/agr-0.10.0-linux-arm64.tar.gz"
      sha256 "dff021df906488cc1898281546618ccccad3c651d3592ebc3e612329e9f739ec"
    end

    on_intel do
      url "https://github.com/TencentCloudAgentRuntime/ags-cli/releases/download/v0.10.0/agr-0.10.0-linux-amd64.tar.gz"
      sha256 "5a38e74a052f71e507314f89571acba7aec9a7a27b88d501d8e60c1e2c06d0da"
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
