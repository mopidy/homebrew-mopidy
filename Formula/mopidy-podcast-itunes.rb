class MopidyPodcastItunes < Formula
  include Language::Python::Virtualenv

  desc "Apple iTunes Store podcast directory for Mopidy-Podcast"
  homepage "https://github.com/tkem/mopidy-podcast-itunes"
  url "https://files.pythonhosted.org/packages/c3/ac/984018dc0974a36dbd923fa7ef6f2f36031a39f5c92f2e8e58d54f502fc4/mopidy_podcast_itunes-4.0.1.tar.gz"
  sha256 "aa1dfc4ae6312f3f94e8573ad758304555ba50f04eb20c08ecf182fa0caa7e46"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/mopidy/homebrew-mopidy/releases/download/mopidy-podcast-itunes-4.0.1"
    sha256 cellar: :any_skip_relocation, arm64_tahoe: "8cc636e96174aafa82c4e96d796c59210102e8c1b776ae0163b008f2c282eab7"
  end

  depends_on "mopidy/mopidy/mopidy"
  depends_on "mopidy/mopidy/mopidy-podcast"
  # The Python version must match the mopidy formula's.
  depends_on "python@3.14"

  pypi_packages exclude_packages: %w[mopidy mopidy-podcast]

  resource "charset-normalizer" do
    url "https://files.pythonhosted.org/packages/c2/c3/cae6d3bdefd96a941ffc247c714ac4babc488a69012e11c058f6c17c6c47/charset_normalizer-3.5.3.tar.gz"
    sha256 "a250888753faa289e2997962fbb17c4960cbdb58575533ca6fceee68c224bdff"
  end

  resource "requests" do
    url "https://files.pythonhosted.org/packages/ac/c3/e2a2b89f2d3e2179abd6d00ebd70bff6273f37fb3e0cc209f48b39d00cbf/requests-2.34.2.tar.gz"
    sha256 "f288924cae4e29463698d6d60bc6a4da69c89185ad1e0bcc4104f584e960b9ed"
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
    (prefix/site_packages/"homebrew-mopidy-podcast-itunes.pth").write \
      "import site; site.addsitedir('#{site_dir}')\n"
  end

  test do
    mopidy = formula_opt_bin("mopidy/mopidy/mopidy")/"mopidy"
    assert_match "[podcast-itunes]", shell_output("#{mopidy} config")
  end
end
