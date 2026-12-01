class Relate < Formula
  desc "Embedded openCypher graph database in a single binary"
  homepage "https://relatedb.ai/"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/relatedb/relate/releases/download/v1.5.0/relate-darwin-arm64"
      sha256 "1f005bd8d1b7167446d6c95e4269905a331fa16197df86cb1476344fa1f03e5b"
    end
    on_intel do
      url "https://github.com/relatedb/relate/releases/download/v1.5.0/relate-darwin-amd64"
      sha256 "eb2df5b75b48c0983ac075242bdfa94f986bea63a621bf4ee9b24c65fc18e855"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/relatedb/relate/releases/download/v1.5.0/relate-linux-arm64"
      sha256 "37a104fa1a8e0b2fe5cb92c6e9e3a44631c44afe2edf94f1765888d53493e9d9"
    end
    on_intel do
      url "https://github.com/relatedb/relate/releases/download/v1.5.0/relate-linux-amd64"
      sha256 "fc4eec69a6bd1d6ece7a08fb058171d932aeee0ab4c53b6b8be194263a59dd1c"
    end
  end

  def install
    libexec.install cached_download => "relate"
    chmod 0755, libexec/"relate"
    (libexec/".relate-package-managed").write <<~JSON
      {"manager":"homebrew","upgrade":"brew upgrade relate"}
    JSON
    bin.install_symlink libexec/"relate"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/relate --version")
  end
end
