class MopidyPibox < Formula
  include Language::Python::Virtualenv

  desc "Party jukebox web client for the Mopidy music server"
  homepage "https://github.com/gbannerman/mopidy-pibox"
  url "https://files.pythonhosted.org/packages/69/5f/3523317b8d1acdc3c568565cccb05898989bdd6e283495972fcaa1398f00/mopidy_pibox-4.0.3.tar.gz"
  sha256 "80eaa4902481be226916a1abc80db160f222f5fc2c1d93f2f15e44b5d3cf3772"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/mopidy/homebrew-mopidy/releases/download/mopidy-pibox-4.0.3"
    sha256 cellar: :any_skip_relocation, arm64_tahoe: "5db6339271c04deda8eec0325c14143247ced6ad62460424f4698296c5ac64bf"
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
    (prefix/site_packages/"homebrew-mopidy-pibox.pth").write \
      "import site; site.addsitedir('#{site_dir}')\n"
  end

  test do
    mopidy = formula_opt_bin("mopidy/mopidy/mopidy")/"mopidy"
    assert_match "[pibox]", shell_output("#{mopidy} config")
  end
end
