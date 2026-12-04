class RomWeaver < Formula
  desc "ROM toolkit: apply IPS/BPS/xdelta patches, convert CHD/RVZ/Z3DS, identify ROMs"
  homepage "https://rom-weaver.com"
  version "0.26.1"
  license "AGPL-3.0-or-later"
  depends_on "brotli" => :build

  resource "cli-assets" do
    url "https://github.com/rom-weaver/rom-weaver/releases/download/v0.26.1/rom-weaver-cli-assets.tar.gz"
    sha256 "cda1eafc2cb8910d8f43142b347401f5c54dfc74c018020fd1d829a42e8c7351"
  end

  resource "identify-data" do
    url "https://github.com/rom-weaver/rom-weaver/releases/download/v0.26.1/rom-weaver-identify-data.tar.br", using: :nounzip
    sha256 "a710a14fcca32aef36015cf7fc8cca9795d7a16f2efa335d4d148f05ac783cbf"
  end

  on_macos do
    on_arm do
      url "https://github.com/rom-weaver/rom-weaver/releases/download/v0.26.1/rom-weaver-darwin-arm64.tar.gz"
      sha256 "196ab7ff977e5336f6f719f1335a1fde0fc92e5acd268a94e606e97de3bbcafe"
    end
    on_intel do
      url "https://github.com/rom-weaver/rom-weaver/releases/download/v0.26.1/rom-weaver-darwin-x64.tar.gz"
      sha256 "1903dbb7038f47d0ff98a71175035a2b6445c9921b1a72cc47813a5e25da2664"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rom-weaver/rom-weaver/releases/download/v0.26.1/rom-weaver-linux-arm64-musl.tar.gz"
      sha256 "31ac7e33015ac2a08fd5ce20e96a2abee1db68da4ca2bc8df62ed70f25330bd3"
    end
    on_intel do
      url "https://github.com/rom-weaver/rom-weaver/releases/download/v0.26.1/rom-weaver-linux-x64-gnu.tar.gz"
      sha256 "f0f052316e89beb00404deffca6ebce1ba1dcbb565dd4097c7d89aa9d55db552"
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
