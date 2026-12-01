class MopidyPibox < Formula
  include Language::Python::Virtualenv

  desc "Party jukebox web client for the Mopidy music server"
  homepage "https://github.com/gbannerman/mopidy-pibox"
  url "https://files.pythonhosted.org/packages/d4/65/0b448828db1f9a04547632bad92e56da457b2917765d157dd87062e3e14e/mopidy_pibox-4.0.4.tar.gz"
  sha256 "8c09683a66748234741a27e60f05eb95458d56216b2d3b605845baeb2434d90d"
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
