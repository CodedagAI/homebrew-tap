class Codedag < Formula
  desc "Run coding agents through pre-arranged development workflows"
  homepage "https://codedag.com"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/CodedagAI/codedag-home/releases/download/v0.1.1/codedag-darwin-arm64.tar.gz"
      sha256 "007e2a6c892960e7486c7af10e815e5a09eeaa6b5fe8c5c853ba5b808df30f78"
    end
    on_intel do
      url "https://github.com/CodedagAI/codedag-home/releases/download/v0.1.1/codedag-darwin-x64.tar.gz"
      sha256 "1e7a0e7a4f1189aca0290cdf3978409072ba794a68e7b8da6b0f5514bf1232df"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/CodedagAI/codedag-home/releases/download/v0.1.1/codedag-linux-arm64.tar.gz"
      sha256 "63f3d1cec656e126ee50508a79aaf3dfb7b672116454dd1ed7cff7da54062a9a"
    end
    on_intel do
      url "https://github.com/CodedagAI/codedag-home/releases/download/v0.1.1/codedag-linux-x64.tar.gz"
      sha256 "cb6c56d24d9faf1be3b95996b25b30ee8c57a3a4c3b34dde821a26fb5fc61a92"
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
      "darwin-arm64" => "136f2c20a633b2575d960bd18007c924e75dd72008f6a64a7d6d43ec2162a191",
      "darwin-x64"   => "976858680a3389f4217ffcbbbb3b1360dd0421486ca3702a3d87e9eb60ac7c11",
      "linux-x64"    => "5268f1e5e62046b64ee4d7bbdaaccf4e2172f8272a5da6bf5001772395217f2b",
      "linux-arm64"  => "c364494a685746aaa5a6ef827e5df8ec1791e58f131da9ee1f7058b52b631bcc",
    }
    platform = "#{OS.mac? ? "darwin" : "linux"}-#{Hardware::CPU.arm? ? "arm64" : "x64"}"
    assert_equal program_sha256.fetch(platform), Digest::SHA256.file(bin/"codedag").hexdigest
  end
end
