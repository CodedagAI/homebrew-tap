class Codedag < Formula
  desc "Run coding agents through pre-arranged development workflows"
  homepage "https://codedag.com"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/CodedagAI/codedag-home/releases/download/v0.1.2/codedag-darwin-arm64.tar.gz"
      sha256 "184cabbe0331de83b42d7c667d9c3725c704c03850fdb594fb8d00ec4e575ccf"
    end
    on_intel do
      url "https://github.com/CodedagAI/codedag-home/releases/download/v0.1.2/codedag-darwin-x64.tar.gz"
      sha256 "77496506413386ae6f40d79307b1e7bdb85ccee4e0338b6a632df204969b43ca"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/CodedagAI/codedag-home/releases/download/v0.1.2/codedag-linux-arm64.tar.gz"
      sha256 "e88dcec07f0197766a6f4ab61d5ece7086186ba1eb2aab7109f4655fde3f2615"
    end
    on_intel do
      url "https://github.com/CodedagAI/codedag-home/releases/download/v0.1.2/codedag-linux-x64.tar.gz"
      sha256 "90ee5feb802982e0d6dd0e1e07e5817967a16a21da5dde6606da8dbb687fac60"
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
      "darwin-arm64" => "b11a4a69f38be06fec4591045d00debec3c71f4f97233b514070d8a74c35816b",
      "darwin-x64"   => "3cea95097d0432fd1461853c66c152b4d6076ca7e0045375f7c8857718b4bc3c",
      "linux-x64"    => "888b1272c6acd3b607191f2ad9481bcf3e5c9759ba8082550d0eb4ebcd25247f",
      "linux-arm64"  => "3365045187eb883b300fea78c1a837ca68f137511559aad0b5a9d87705e01749",
    }
    platform = "#{OS.mac? ? "darwin" : "linux"}-#{Hardware::CPU.arm? ? "arm64" : "x64"}"
    assert_equal program_sha256.fetch(platform), Digest::SHA256.file(bin/"codedag").hexdigest
  end
end
