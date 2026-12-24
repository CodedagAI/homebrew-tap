class Codedag < Formula
  desc "Run coding agents through pre-arranged development workflows"
  homepage "https://codedag.com"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/CodedagAI/codedag-home/releases/download/v0.1.3/codedag-darwin-arm64.tar.gz"
      sha256 "1b7ef26a097baa1265cc272d49648b88e57c59a043c99fb293335c7cc2f4958f"
    end
    on_intel do
      url "https://github.com/CodedagAI/codedag-home/releases/download/v0.1.3/codedag-darwin-x64.tar.gz"
      sha256 "af0ad38cb5e2e5c3002034ba157066fc31d7d174a9afe0c508c21d39d4fd6e0e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/CodedagAI/codedag-home/releases/download/v0.1.3/codedag-linux-arm64.tar.gz"
      sha256 "4afebe9157d31aff09e1483da2ee9eac29e3193e4adfd6029466cc13e67d8ff1"
    end
    on_intel do
      url "https://github.com/CodedagAI/codedag-home/releases/download/v0.1.3/codedag-linux-x64.tar.gz"
      sha256 "1a7ca0fe2f3c36f5c7eeeafff93cb3bc6625366e24a0802b133485551468ce92"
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
      "darwin-arm64" => "01bf0eec4f505a23f68c8c126d5541e45491d067331ca3f2631ced4068a4b067",
      "darwin-x64"   => "7b8ef06826e2c6ec7dd7fe50619dc8f68e586c36aae308b92036effca924e55d",
      "linux-x64"    => "24196c6ae52ff0d60f3e9f06ea932fb643e8f29190852ad786f06919d300e0f2",
      "linux-arm64"  => "a184f2a45646791bcd85477ea949bd0ec11b25dfc47b2888da35f9c4a018e772",
    }
    platform = "#{OS.mac? ? "darwin" : "linux"}-#{Hardware::CPU.arm? ? "arm64" : "x64"}"
    assert_equal program_sha256.fetch(platform), Digest::SHA256.file(bin/"codedag").hexdigest
  end
end
