class Passwoven < Formula
  desc "Let scripts and coding agents use passwords by name"
  homepage "https://github.com/iashc/passwoven-cli"
  url "https://github.com/iashc/passwoven-cli/releases/download/v0.1.0/passwoven-0.1.0-aarch64-apple-darwin.tar.gz"
  version "0.1.0"
  sha256 "c4b02e35bd01dd0239ade568f5f5f87f897082e9ce813a20609563e374d8acd7"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "passwoven"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/passwoven --version")
  end
end
