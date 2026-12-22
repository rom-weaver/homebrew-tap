class RomWeaver < Formula
  desc "ROM toolkit: apply IPS/BPS/xdelta patches, convert CHD/RVZ/Z3DS, identify ROMs"
  homepage "https://rom-weaver.com"
  version "0.29.0"
  license "AGPL-3.0-or-later"
  depends_on "brotli" => :build

  resource "cli-assets" do
    url "https://github.com/rom-weaver/rom-weaver/releases/download/v0.29.0/rom-weaver-cli-assets.tar.gz"
    sha256 "293dcbcd8701ee1fab28e2c5073492fcaadee3c64653c5bc0617e825f02fc315"
  end

  resource "identify-data" do
    url "https://github.com/rom-weaver/rom-weaver/releases/download/v0.29.0/rom-weaver-identify-data.tar.br", using: :nounzip
    sha256 "a710a14fcca32aef36015cf7fc8cca9795d7a16f2efa335d4d148f05ac783cbf"
  end

  on_macos do
    on_arm do
      url "https://github.com/rom-weaver/rom-weaver/releases/download/v0.29.0/rom-weaver-darwin-arm64.tar.gz"
      sha256 "57d23d21ae98df69cf2b9c6c063480afae6a0eba540b737926890d4c0d7adabe"
    end
    on_intel do
      url "https://github.com/rom-weaver/rom-weaver/releases/download/v0.29.0/rom-weaver-darwin-x64.tar.gz"
      sha256 "7387bd2703874c414e709f976b5ea5040cd64c206da2d360f6343aeec5944a8c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rom-weaver/rom-weaver/releases/download/v0.29.0/rom-weaver-linux-arm64-musl.tar.gz"
      sha256 "c1a43d0d1a8d612414e9aeb10e34ec871b7be340ef9f614761b3dd3de9b42fc4"
    end
    on_intel do
      url "https://github.com/rom-weaver/rom-weaver/releases/download/v0.29.0/rom-weaver-linux-x64-gnu.tar.gz"
      sha256 "0f6e25de0e129be493b7a8c4d1d772f124cda0f263cfb3140a7df2942021df50"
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
