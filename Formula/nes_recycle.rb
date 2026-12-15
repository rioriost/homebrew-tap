class NesRecycle < Formula
  include Language::Python::Virtualenv

  desc "CLI tool for previewing and submitting the Nespresso recycling pickup form over HTTP"
  homepage "https://github.com/rioriost/nes_recycle"
  url "https://github.com/rioriost/nes_recycle/releases/download/0.0.7/nes_recycle-0.0.7.tar.gz"
  sha256 "9ca6a33b829cf3bbc08ebe8a10baf0172402888c3e42cfdb5758e19ab906c3cb"
  license "MIT"

  depends_on "python@3.14"

  def install
    if OS.mac?
      ENV.append "LDFLAGS", "-Wl,-headerpad_max_install_names"
      ENV.append "RUSTFLAGS", "-C link-arg=-Wl,-headerpad_max_install_names"
    end
    cd "." do
      virtualenv_install_with_resources
    end
  end

  test do
    system "#{bin}/nes_recycle", "--help"
  end
end
