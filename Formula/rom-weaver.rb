class RomWeaver < Formula
  desc "ROM toolkit: apply IPS/BPS/xdelta patches, convert CHD/RVZ/Z3DS, identify ROMs"
  homepage "https://rom-weaver.com"
  version "0.26.0"
  license "AGPL-3.0-or-later"
  depends_on "brotli" => :build

  resource "cli-assets" do
    url "https://github.com/rom-weaver/rom-weaver/releases/download/v0.26.0/rom-weaver-cli-assets.tar.gz"
    sha256 "58096c8fcd2f8ec30edda04c6f4d7033bdc327cbacd6e66f0ba556fed2dc3c0c"
  end

  resource "identify-data" do
    url "https://github.com/rom-weaver/rom-weaver/releases/download/v0.26.0/rom-weaver-identify-data.tar.br", using: :nounzip
    sha256 "a710a14fcca32aef36015cf7fc8cca9795d7a16f2efa335d4d148f05ac783cbf"
  end

  on_macos do
    on_arm do
      url "https://github.com/rom-weaver/rom-weaver/releases/download/v0.26.0/rom-weaver-darwin-arm64.tar.gz"
      sha256 "4dab1d0b9bb776edfca88608fb3f7b878ce531f7c4845ddb8476f646978c96ea"
    end
    on_intel do
      url "https://github.com/rom-weaver/rom-weaver/releases/download/v0.26.0/rom-weaver-darwin-x64.tar.gz"
      sha256 "8a2abeda5efd118b4a706d4cb4e6a90ddfeac690d0f74d315a1c4cf720a8e792"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rom-weaver/rom-weaver/releases/download/v0.26.0/rom-weaver-linux-arm64-musl.tar.gz"
      sha256 "c26397a86ca9bdc5351a2fc62940de2cb85396064901dc238e1f1940c8030691"
    end
    on_intel do
      url "https://github.com/rom-weaver/rom-weaver/releases/download/v0.26.0/rom-weaver-linux-x64-gnu.tar.gz"
      sha256 "61f33d4ec20567b976fa7d1cf39784ba196f56451aa14f88adf0f3cbe23a9b83"
    end
  end

  def install
    bin.install "rom-weaver"
    resource("cli-assets").stage do
      man1.install Dir["man/*.1"]
      bash_completion.install "completions/rom-weaver.bash" => "rom-weaver"
      zsh_completion.install "completions/_rom-weaver"
      fish_completion.install "completions/rom-weaver.fish"
    end
    resource("identify-data").stage do
      system "brotli", "--decompress", "--force", "--output=identify-data.tar", "rom-weaver-identify-data.tar.br"
      system "tar", "--extract", "--file", "identify-data.tar"
      share.install "share/rom-weaver"
    end
  end

  test do
    system bin/"rom-weaver", "--version"
  end
end
