class Hyprhaven < Formula
  desc "Random wallpaper daemon for wallhaven.cc"
  homepage "https://github.com/ktkv419/hyprhaven"
  version "0.8.1"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/ktkv419/hyprhaven/releases/download/v#{version}/hyprhaven_#{version}_darwin_arm64.tar.gz"
      sha256 "bc46fd0cc412614a6c4e624b708a0e9bd5907f8fd641b0b99956e8e852ab12b3"
    end

    on_intel do
      url "https://github.com/ktkv419/hyprhaven/releases/download/v#{version}/hyprhaven_#{version}_darwin_amd64.tar.gz"
      sha256 "d31a127eabe2d8bc56b72bb3825dafcfd4579fca20ed23a12d109c86dfda49bc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ktkv419/hyprhaven/releases/download/v#{version}/hyprhaven_#{version}_linux_arm64.tar.gz"
      sha256 "9eeb2b30c2625bd08db8cc6f2ba8d8f36ab7d15612bdc0ac256182942caab836"
    end

    on_intel do
      url "https://github.com/ktkv419/hyprhaven/releases/download/v#{version}/hyprhaven_#{version}_linux_amd64.tar.gz"
      sha256 "fae874f810a9f7f2f3a1a8e1befccfce1fdbf3b057fb0a78a13b803075207f1a"
    end
  end

  def install
    bin.install "hyprhaven"
  end

  service do
    run [opt_bin/"hyprhaven"]
    keep_alive true
    log_path var/"log/hyprhaven.log"
    error_log_path var/"log/hyprhaven.error.log"
  end

  def caveats
    <<~EOS
      To run hyprhaven as a background service and start it at login:
        brew services start hyprhaven

      The service uses the default 15-minute interval. For custom flags, run
      hyprhaven under your own supervisor instead.

      On Linux, hyprhaven needs a supported desktop session (GNOME, KDE, XFCE,
      etc.). Wayland compositors need swaybg; i3 needs feh.
    EOS
  end

  test do
    assert_match "Usage: hyprhaven", shell_output("#{bin}/hyprhaven -h 2>&1")
  end
end
