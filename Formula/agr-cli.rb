class AgrCli < Formula
  desc "CLI for Tencent Cloud Agent Runtime"
  homepage "https://github.com/TencentCloudAgentRuntime/ags-cli"
  license "Apache-2.0"

  bottle do
    root_url "https://ghcr.io/v2/tencentcloudagentruntime/tap"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "3c248c6ad4ecccad09476adace9bdf90883d308b5f46c03bdb92ce346382e7d4"
    sha256 cellar: :any_skip_relocation, sequoia:      "252c1be37b516ac4eb5989d61567a9eeb5c1958e832fc64c298f3e75dd2b5fbe"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "738180f310fe9716a268e48774abed3911078da4d0b88c1b0952985fb1c49010"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "77e643e12521d24ad8670dec4b0c22b553b46950c822198fcb32b0c901766d39"
  end

  on_macos do
    on_arm do
      url "https://github.com/TencentCloudAgentRuntime/ags-cli/releases/download/v0.9.0/agr-0.9.0-darwin-arm64.tar.gz"
      sha256 "2356ec0342a4a16c2a262f61cb12fec94447c5362e7de34d9e66021f8d99518e"
    end

    on_intel do
      url "https://github.com/TencentCloudAgentRuntime/ags-cli/releases/download/v0.9.0/agr-0.9.0-darwin-amd64.tar.gz"
      sha256 "ab3cb519adea77946aa70ed8d6b916749a5c2552ad3914f2fdeccbebda549066"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/TencentCloudAgentRuntime/ags-cli/releases/download/v0.9.0/agr-0.9.0-linux-arm64.tar.gz"
      sha256 "815a547fb3c142d120e1744279e6df64d4b5bd994d51daac2f8707d370c0c176"
    end

    on_intel do
      url "https://github.com/TencentCloudAgentRuntime/ags-cli/releases/download/v0.9.0/agr-0.9.0-linux-amd64.tar.gz"
      sha256 "708c2dee9d1bc8a27abc774a3f463f3fce375d6b8ecb493cc753fd383461946c"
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
