class Recdr < Formula
  desc "Screen recorder that AI agents drive through a CLI and an MCP server"
  homepage "https://github.com/dzikrisyairozi/recdr"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dzikrisyairozi/recdr/releases/download/v0.2.0/recdr-aarch64-apple-darwin.tar.gz"
      sha256 "ed5234884d2e75db3e466810de454dc73a6ce66a292ea5771781ace44f0cf0f5"
    end
    on_intel do
      url "https://github.com/dzikrisyairozi/recdr/releases/download/v0.2.0/recdr-x86_64-apple-darwin.tar.gz"
      sha256 "26c448a05a2acc29f9bc4db07715523ba317ec75213d0dd574942541de748c0e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dzikrisyairozi/recdr/releases/download/v0.2.0/recdr-aarch64-unknown-linux-musl.tar.gz"
      sha256 "507046f24ca9c96daa2f7a5017e92c208551c502435f21e09ec249198e206111"
    end
    on_intel do
      url "https://github.com/dzikrisyairozi/recdr/releases/download/v0.2.0/recdr-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9ca3e9e4d50acf65f9f8ff8a03d671882c449a17904dc176b97d467406d25c5b"
    end
  end

  def install
    bin.install "recdr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/recdr --version")
  end
end
