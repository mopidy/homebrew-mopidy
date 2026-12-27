class MopidyInternetarchive < Formula
  include Language::Python::Virtualenv

  desc "Internet Archive backend for the Mopidy music server"
  homepage "https://github.com/tkem/mopidy-internetarchive"
  url "https://files.pythonhosted.org/packages/90/d6/792922a7d4f271fb7eadb435f008ba3e60b771a4c0d2bc00bc21e10aef57/mopidy_internetarchive-4.0.2.tar.gz"
  sha256 "a3f781497aa8129c76d866d63de6a48c8f28269ea04f4f89d9d7361213780137"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/mopidy/homebrew-mopidy/releases/download/mopidy-internetarchive-4.0.2"
    sha256 cellar: :any_skip_relocation, arm64_tahoe: "3f2b79de38c83c7ef499989bb5dbeee040a8ce7e21a2189d00b5901eb2b964c8"
  end

  depends_on "mopidy/mopidy/mopidy"
  # The Python version must match the mopidy formula's.
  depends_on "python@3.14"

  pypi_packages exclude_packages: "mopidy"

  resource "cachetools" do
    url "https://files.pythonhosted.org/packages/70/8f/a366660659cbbb76e9667021694495a74d4078074320cd6d757aeaa79fa2/cachetools-8.0.5.tar.gz"
    sha256 "cc2dbc2ee6c37e275b479eb2d3600582ac084a2018c19d2365be32f039264300"
  end

  resource "charset-normalizer" do
    url "https://files.pythonhosted.org/packages/c2/c3/cae6d3bdefd96a941ffc247c714ac4babc488a69012e11c058f6c17c6c47/charset_normalizer-3.5.3.tar.gz"
    sha256 "a250888753faa289e2997962fbb17c4960cbdb58575533ca6fceee68c224bdff"
  end

  resource "requests" do
    url "https://files.pythonhosted.org/packages/ac/c3/e2a2b89f2d3e2179abd6d00ebd70bff6273f37fb3e0cc209f48b39d00cbf/requests-2.34.2.tar.gz"
    sha256 "f288924cae4e29463698d6d60bc6a4da69c89185ad1e0bcc4104f584e960b9ed"
  end

  resource "uritools" do
    url "https://files.pythonhosted.org/packages/35/79/be30f7f63e7b28096171839b1cbad8542c26398c2999b3ec754b7047405b/uritools-7.0.3.tar.gz"
    sha256 "4b3583376a3c050028ff618130f6d9aa5a4a53326a0642c9c1dad851dd82bfb4"
  end

  resource "urllib3" do
    url "https://files.pythonhosted.org/packages/d4/a4/bbf89623456fed491a6620fb1983795ae40d3bdd29baa3816895f4047240/urllib3-2.8.1.tar.gz"
    sha256 "e7d3300530d62cdca7358781619e2d9ec169098e948ec0a2c5bef45b652f6b95"
  end

  def install
    virtualenv_install_with_resources

    # Register the extension with the mopidy formula's venv: this .pth file
    # gets linked into HOMEBREW_PREFIX/lib/python3.14/site-packages, which
    # the brewed python processes at startup (also inside mopidy's venv, as
    # it is created with --system-site-packages).
    site_packages = Language::Python.site_packages("python3.14")
    site_dir = libexec/site_packages
    (prefix/site_packages/"homebrew-mopidy-internetarchive.pth").write \
      "import site; site.addsitedir('#{site_dir}')\n"
  end

  test do
    mopidy = formula_opt_bin("mopidy/mopidy/mopidy")/"mopidy"
    assert_match "[internetarchive]", shell_output("#{mopidy} config")
  end
end
