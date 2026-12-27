class Taarof < Formula
  desc "Shares one Mac between the tests and builds of several coding agents"
  homepage "https://github.com/47vigen/taarof"
  url "https://github.com/47vigen/taarof/releases/download/v0.1.0/taarof-0.1.0-macos-arm64.tar.gz"
  version "0.1.0"
  sha256 "62e21371c667b32fe454e5607d1ecb44032415876670cb00c8d5662695c68d72"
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
