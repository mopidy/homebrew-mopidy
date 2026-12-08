class MopidyBeets < Formula
  include Language::Python::Virtualenv

  desc "Beets backend for the Mopidy music server"
  homepage "https://github.com/mopidy/mopidy-beets"
  url "https://files.pythonhosted.org/packages/63/d2/4e5cd6e9bd5d6aa45922a1fce787069ee7a0f12938364534dc0591d50cca/mopidy_beets-5.1.0.tar.gz"
  sha256 "48032a286ad4fa5d715433814455dc6d1cbde1e6821fdb3677071ebc4430ceb2"
  license "MIT"

  bottle do
    root_url "https://github.com/mopidy/homebrew-mopidy/releases/download/mopidy-beets-5.0.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe: "c11d75f4c1b91d5562c0e3245c97fab47a07de2ee736c37adc034519eebd9145"
  end

  depends_on "mopidy/mopidy/mopidy"
  # The Python version must match the mopidy formula's.
  depends_on "python@3.14"

  pypi_packages exclude_packages: "mopidy"

  def install
    virtualenv_install_with_resources

    # Register the extension with the mopidy formula's venv: this .pth file
    # gets linked into HOMEBREW_PREFIX/lib/python3.14/site-packages, which
    # the brewed python processes at startup (also inside mopidy's venv, as
    # it is created with --system-site-packages).
    site_packages = Language::Python.site_packages("python3.14")
    site_dir = libexec/site_packages
    (prefix/site_packages/"homebrew-mopidy-beets.pth").write \
      "import site; site.addsitedir('#{site_dir}')\n"
  end

  test do
    mopidy = formula_opt_bin("mopidy/mopidy/mopidy")/"mopidy"
    assert_match "[beets]", shell_output("#{mopidy} config")
  end
end
