class Codedag < Formula
  desc "Run coding agents through pre-arranged development workflows"
  homepage "https://codedag.com"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/CodedagAI/codedag-home/releases/download/v0.1.0/codedag-darwin-arm64.tar.gz"
      sha256 "901826bbfaea704244ad981a63c5c97452eea7bcc4cb58b7e4718bb3e8f2ec97"
    end
    on_intel do
      url "https://github.com/CodedagAI/codedag-home/releases/download/v0.1.0/codedag-darwin-x64.tar.gz"
      sha256 "b414426b5707cc46bb613945c9ecadd0a877a68ec611c7910edc7c41fdbe562e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/CodedagAI/codedag-home/releases/download/v0.1.0/codedag-linux-arm64.tar.gz"
      sha256 "6781e20d84c0f5473772784df8692b6b169506eb351c3229c6da1e772fd22a37"
    end
    on_intel do
      url "https://github.com/CodedagAI/codedag-home/releases/download/v0.1.0/codedag-linux-x64.tar.gz"
      sha256 "4c0b0f147ecfeabaf3b9dd9e1bba7daa936acb56b6c4bbe2f3d320fac3174cc8"
    end
  end

  conflicts_with "codedag-next", because: "both install the codedag and cdg executables"

  def install
    bin.install "codedag"
    bin.install_symlink bin/"codedag" => "cdg"
    prefix.install "THIRD_PARTY_NOTICES.txt"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/codedag --version").strip
    program_sha256 = {
      "darwin-arm64" => "632156fd054d331624c92e501e83b29e6636c20fbf1bd673c103eeeacd4e6c54",
      "darwin-x64"   => "23d93178618008d2d820dfa1b5c21c4b3749168ebca8ab2abbe59ad79003fd3f",
      "linux-x64"    => "f7adff7ca2b23a924eac62e208396bcd2f4f496a60484a9d151cc4c7d7b1cd74",
      "linux-arm64"  => "7d734271d06b67e8e8a8a498c4f271998e8e6f69c14fb051ecad9d5fbee78d8c",
    }
    platform = "#{OS.mac? ? "darwin" : "linux"}-#{Hardware::CPU.arm? ? "arm64" : "x64"}"
    assert_equal program_sha256.fetch(platform), Digest::SHA256.file(bin/"codedag").hexdigest
  end
end
