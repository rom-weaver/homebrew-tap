class RomWeaver < Formula
  desc "ROM toolkit: apply IPS/BPS/xdelta patches, convert CHD/RVZ/Z3DS, identify ROMs"
  homepage "https://rom-weaver.com"
  version "0.29.1"
  license "AGPL-3.0-or-later"
  depends_on "brotli" => :build

  resource "cli-assets" do
    url "https://github.com/rom-weaver/rom-weaver/releases/download/v0.29.1/rom-weaver-cli-assets.tar.gz"
    sha256 "c8be92dd8e7dce0a75dc43839d632602da2d247b39e17298d35a0c888d589ec6"
  end

  resource "identify-data" do
    url "https://github.com/rom-weaver/rom-weaver/releases/download/v0.29.1/rom-weaver-identify-data.tar.br", using: :nounzip
    sha256 "a710a14fcca32aef36015cf7fc8cca9795d7a16f2efa335d4d148f05ac783cbf"
  end

  on_macos do
    on_arm do
      url "https://github.com/rom-weaver/rom-weaver/releases/download/v0.29.1/rom-weaver-darwin-arm64.tar.gz"
      sha256 "134d2991113d85c0cac4c0239de19ea879d3ff32b18d03ad427afe1541b3e6e6"
    end
    on_intel do
      url "https://github.com/rom-weaver/rom-weaver/releases/download/v0.29.1/rom-weaver-darwin-x64.tar.gz"
      sha256 "5a19deba7491b25ebb5ddfbb498f63bc6e3b1d4ec90c51aef165e30cb11a092c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rom-weaver/rom-weaver/releases/download/v0.29.1/rom-weaver-linux-arm64-musl.tar.gz"
      sha256 "defcf11bf0af5421d714f0f863e9966ca48828183a12bde68f6d9a14536c29e7"
    end
    on_intel do
      url "https://github.com/rom-weaver/rom-weaver/releases/download/v0.29.1/rom-weaver-linux-x64-gnu.tar.gz"
      sha256 "b643c1fc5e12e50240364c88cf57279c558d63dd8d778f3068ac0cf6b1ea93ab"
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
