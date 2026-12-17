class Rtiai < Formula
  desc "RTI AI CLI for Run-Time Expert and Chat"
  homepage "https://github.com/realtimeinnovations/rtiai-cli-feedback"
  version "0.1.0"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/realtimeinnovations/rtiai-cli-feedback/releases/download/v0.1.0/rtiai_darwin_arm64.tar.gz"
      sha256 "ba5ea069bdab9ae829fa19bf8d8f8342858b36f3427c0cb6338f7c5b2a9c3d30"
    else
      url "https://github.com/realtimeinnovations/rtiai-cli-feedback/releases/download/v0.1.0/rtiai_darwin_amd64.tar.gz"
      sha256 "61cfe37c80cd0783480a3e95ab2beccf3d235b360aa054dd73545a8d3e8d4490"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/realtimeinnovations/rtiai-cli-feedback/releases/download/v0.1.0/rtiai_linux_arm64.tar.gz"
      sha256 "b77ca434f006301281649485f17752ad033fa56e93cedcd83e57c32ba86f1478"
    else
      url "https://github.com/realtimeinnovations/rtiai-cli-feedback/releases/download/v0.1.0/rtiai_linux_amd64.tar.gz"
      sha256 "32af40c3e2e20aaa7d826dd47bc7f3bab0c74fc2a94064a1c45fdf4b66ec62e8"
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
