class RomWeaver < Formula
  desc "ROM toolkit: apply IPS/BPS/xdelta patches, convert CHD/RVZ/Z3DS, identify ROMs"
  homepage "https://rom-weaver.com"
  version "0.29.2"
  license "AGPL-3.0-or-later"
  depends_on "brotli" => :build

  resource "cli-assets" do
    url "https://github.com/rom-weaver/rom-weaver/releases/download/v0.29.2/rom-weaver-cli-assets.tar.gz"
    sha256 "d761afcb2c32454301153c5cf8502c38626a837e4358f48b76c39e89897a58fb"
  end

  resource "identify-data" do
    url "https://github.com/rom-weaver/rom-weaver/releases/download/v0.29.2/rom-weaver-identify-data.tar.br", using: :nounzip
    sha256 "a710a14fcca32aef36015cf7fc8cca9795d7a16f2efa335d4d148f05ac783cbf"
  end

  on_macos do
    on_arm do
      url "https://github.com/rom-weaver/rom-weaver/releases/download/v0.29.2/rom-weaver-darwin-arm64.tar.gz"
      sha256 "08418dd5122a77e82b3ff2390a4b9c0b1103cf05626db4e1aa7ae6a8be614d5c"
    end
    on_intel do
      url "https://github.com/rom-weaver/rom-weaver/releases/download/v0.29.2/rom-weaver-darwin-x64.tar.gz"
      sha256 "6b3707c5ac7452d8725e07adda5f2fe4db72fa43a641986f42f3a57a1ad5584a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rom-weaver/rom-weaver/releases/download/v0.29.2/rom-weaver-linux-arm64-musl.tar.gz"
      sha256 "a629d893c2121e16eff171b89b6a986f9e7b6cbc3c551a57cd7c65ca63cef03a"
    end
    on_intel do
      url "https://github.com/rom-weaver/rom-weaver/releases/download/v0.29.2/rom-weaver-linux-x64-gnu.tar.gz"
      sha256 "70cb1765590fe5dd38d45eb344670c6f33dee430053a46f1ee9cf6f7add8a04f"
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
