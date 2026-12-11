class RomWeaver < Formula
  desc "ROM toolkit: apply IPS/BPS/xdelta patches, convert CHD/RVZ/Z3DS, identify ROMs"
  homepage "https://rom-weaver.com"
  version "0.27.0"
  license "AGPL-3.0-or-later"
  depends_on "brotli" => :build

  resource "cli-assets" do
    url "https://github.com/rom-weaver/rom-weaver/releases/download/v0.27.0/rom-weaver-cli-assets.tar.gz"
    sha256 "acee9b28b26c79df528ef49c405b425684f3914eae5ebf9d06887a3368c44ac7"
  end

  resource "identify-data" do
    url "https://github.com/rom-weaver/rom-weaver/releases/download/v0.27.0/rom-weaver-identify-data.tar.br", using: :nounzip
    sha256 "a710a14fcca32aef36015cf7fc8cca9795d7a16f2efa335d4d148f05ac783cbf"
  end

  on_macos do
    on_arm do
      url "https://github.com/rom-weaver/rom-weaver/releases/download/v0.27.0/rom-weaver-darwin-arm64.tar.gz"
      sha256 "0135d8d5b1256ef850ac8a0dd841dd135ef163429c4504640a608feebd6c498b"
    end
    on_intel do
      url "https://github.com/rom-weaver/rom-weaver/releases/download/v0.27.0/rom-weaver-darwin-x64.tar.gz"
      sha256 "b939a3623b3ac36ac9db7b1a4eb346b6a6ffd2b922a26529a2ed23e68db60ec9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rom-weaver/rom-weaver/releases/download/v0.27.0/rom-weaver-linux-arm64-musl.tar.gz"
      sha256 "de750e70d2a47fc000879a43f7a019c8160384ecd5f2e56a3acad2723c47b2eb"
    end
    on_intel do
      url "https://github.com/rom-weaver/rom-weaver/releases/download/v0.27.0/rom-weaver-linux-x64-gnu.tar.gz"
      sha256 "98e212fade93e019a8d4f6940e111b3204d328465e85a996c929454ac22ba46a"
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
