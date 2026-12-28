class Taarof < Formula
  desc "Shares one Mac between the tests and builds of several coding agents"
  homepage "https://github.com/47vigen/taarof"
  url "https://github.com/47vigen/taarof/releases/download/v0.2.0/taarof-0.2.0-macos-arm64.tar.gz"
  version "0.2.0"
  sha256 "e3bf6d3a6788dea6bb75aeb1a6727f17f3da68569c45f7a59dc071ff359874b6"
  license "Apache-2.0"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  def install
    bin.install "taarof", "taarof-panel"
    prefix.install "THIRD-PARTY-NOTICES.md"
  end

  def caveats
    <<~TEXT
      To set this Mac up:
        taarof init
      Before you uninstall, take that back:
        taarof init --remove
    TEXT
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/taarof --version")
    ENV["TAAROF_HOME"] = testpath/"state"
    (testpath/"state").mkpath
    (testpath/"state").chmod 0700
    assert_equal "hello", shell_output("#{bin}/taarof echo hello").strip
  end
end
