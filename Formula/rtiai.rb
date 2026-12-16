class Rtiai < Formula
  desc "RTI AI CLI for Run-Time Expert and Chat"
  homepage "https://github.com/realtimeinnovations/rtiai-cli-feedback"
  version "0.1.0"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/realtimeinnovations/rtiai-cli-feedback/releases/download/v0.1.0/rtiai_darwin_arm64.tar.gz"
      sha256 "74170a0f85535f36836856d8c52125ac02f88821e6b177ced50520e8a5c9ab62"
    else
      url "https://github.com/realtimeinnovations/rtiai-cli-feedback/releases/download/v0.1.0/rtiai_darwin_amd64.tar.gz"
      sha256 "2506e6154bd188fdddeba5691ddad99f0bd9e0b5650687cdb7cd5b844ad20917"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/realtimeinnovations/rtiai-cli-feedback/releases/download/v0.1.0/rtiai_linux_arm64.tar.gz"
      sha256 "166cfc2eeda9d30ebb168453a9a4b62ef11e6c03409a0b26546d64bbda04fb50"
    else
      url "https://github.com/realtimeinnovations/rtiai-cli-feedback/releases/download/v0.1.0/rtiai_linux_amd64.tar.gz"
      sha256 "aaf7256054ea55104e71ba06a1db1c8743acc0c4a21b037c3e7a47f52e2f5302"
    end
  end

  def install
    bin.install "rtiai"
    generate_completions_from_executable(bin/"rtiai", "completion")
  end

  def caveats
    "After upgrading, run rtiai rte doctor to check your RTE. Run rtiai rte setup if dependencies need repair."
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rtiai --version")
  end
end
