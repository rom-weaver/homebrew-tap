class RomWeaver < Formula
  desc "ROM toolkit: apply IPS/BPS/xdelta patches, convert CHD/RVZ/Z3DS, identify ROMs"
  homepage "https://rom-weaver.com"
  version "0.28.0"
  license "AGPL-3.0-or-later"
  depends_on "brotli" => :build

  resource "cli-assets" do
    url "https://github.com/rom-weaver/rom-weaver/releases/download/v0.28.0/rom-weaver-cli-assets.tar.gz"
    sha256 "54d84fdc1ecd48b8b319f87917245dd6b878c65174bb5e7f11ffde3968aebef5"
  end

  resource "identify-data" do
    url "https://github.com/rom-weaver/rom-weaver/releases/download/v0.28.0/rom-weaver-identify-data.tar.br", using: :nounzip
    sha256 "a710a14fcca32aef36015cf7fc8cca9795d7a16f2efa335d4d148f05ac783cbf"
  end

  on_macos do
    on_arm do
      url "https://github.com/rom-weaver/rom-weaver/releases/download/v0.28.0/rom-weaver-darwin-arm64.tar.gz"
      sha256 "01f18d69166dfba47b65758981a6ba1d2f18c6d9ecdea055cdb9516ea75f46f8"
    end
    on_intel do
      url "https://github.com/rom-weaver/rom-weaver/releases/download/v0.28.0/rom-weaver-darwin-x64.tar.gz"
      sha256 "1e667e0c06a66b208719fb4d10eefd54caeef2472cec2b13391f3e4771bc8283"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rom-weaver/rom-weaver/releases/download/v0.28.0/rom-weaver-linux-arm64-musl.tar.gz"
      sha256 "482feab7791a7838944d88271ee6d548b8716adc3240da0be171244e0f453709"
    end
    on_intel do
      url "https://github.com/rom-weaver/rom-weaver/releases/download/v0.28.0/rom-weaver-linux-x64-gnu.tar.gz"
      sha256 "277dd3b84e76cbb97210f74b4c7369f00b62c33d80bfeda96d16e32fb9cf549a"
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
