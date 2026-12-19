class Astroframe < Formula
  desc "Convert FITS and XISF astronomical image frames, and show what they hold"
  homepage "https://github.com/macourteau/astroframe-rs"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/macourteau/astroframe-rs/releases/download/cli-v0.5.1/astroframe-0.5.1-aarch64-apple-darwin.tar.gz"
      sha256 "65d092661609eef5ad9d4a2ddd5642aa5c9883a3d9e4475debcfb4397bc1e245"
    end
    on_intel do
      url "https://github.com/macourteau/astroframe-rs/releases/download/cli-v0.5.1/astroframe-0.5.1-x86_64-apple-darwin.tar.gz"
      sha256 "16d7d31087ea6d80fb3f7f33ef693d6a037450bb6df11ba2b6b4a3873d55aabf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/macourteau/astroframe-rs/releases/download/cli-v0.5.1/astroframe-0.5.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "72b27477b57fcd107bebf50af431dd3df8bb4c953dcc51f8b9dfb42d075608d1"
    end
    on_intel do
      url "https://github.com/macourteau/astroframe-rs/releases/download/cli-v0.5.1/astroframe-0.5.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "48f2f0691cacfd7ab0802bbc68ce626a38204e9a0838e964bfdb2f0b1983b32e"
    end
  end

  def install
    bin.install "astroframe"
    man1.install Dir["man/*.1"]
    bash_completion.install "completions/astroframe.bash" => "astroframe"
    zsh_completion.install "completions/_astroframe"
    fish_completion.install "completions/astroframe.fish"
    pwsh_completion.install "completions/_astroframe.ps1"
    doc.install "licenses"
  end

  test do
    values = { "SIMPLE" => "T", "BITPIX" => "8", "NAXIS" => "2", "NAXIS1" => "4", "NAXIS2" => "3" }
    cards = values.map { |key, value| "#{key.ljust(8)}= #{value.rjust(20)}".ljust(80) }
    (testpath/"frame.fits").binwrite([*cards, "END"].join.ljust(2880) + "\0".ljust(2880, "\0"))
    system bin/"astroframe", "convert", "frame.fits", "--to", "xisf"
    assert_match "4 x 3", shell_output("#{bin}/astroframe info frame.xisf")
  end
end
