class MopidyPodcast < Formula
  include Language::Python::Virtualenv

  desc "Podcast backend for the Mopidy music server"
  homepage "https://github.com/tkem/mopidy-podcast"
  url "https://files.pythonhosted.org/packages/41/ba/4aae8a7c799ab0360d136db420d9e3f61ae138d1478873585cc46aa412ab/mopidy_podcast-4.0.1.tar.gz"
  sha256 "8583412be78b98e11d261533b13fe614085c119be946e2e396b3e519cd096316"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/mopidy/homebrew-mopidy/releases/download/mopidy-podcast-4.0.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe: "f358bc9828f990e30aa8e5cfaf5475e5b255f2542b4551a1b62f8070a749ddb1"
  end

  depends_on "mopidy/mopidy/mopidy"
  # The Python version must match the mopidy formula's.
  depends_on "python@3.14"

  pypi_packages exclude_packages: "mopidy"

  resource "cachetools" do
    url "https://files.pythonhosted.org/packages/70/8f/a366660659cbbb76e9667021694495a74d4078074320cd6d757aeaa79fa2/cachetools-8.0.5.tar.gz"
    sha256 "cc2dbc2ee6c37e275b479eb2d3600582ac084a2018c19d2365be32f039264300"
  end

  resource "uritools" do
    url "https://files.pythonhosted.org/packages/35/79/be30f7f63e7b28096171839b1cbad8542c26398c2999b3ec754b7047405b/uritools-7.0.3.tar.gz"
    sha256 "4b3583376a3c050028ff618130f6d9aa5a4a53326a0642c9c1dad851dd82bfb4"
  end

  def install
    virtualenv_install_with_resources

    # Register the extension with the mopidy formula's venv: this .pth file
    # gets linked into HOMEBREW_PREFIX/lib/python3.14/site-packages, which
    # the brewed python processes at startup (also inside mopidy's venv, as
    # it is created with --system-site-packages).
    site_packages = Language::Python.site_packages("python3.14")
    site_dir = libexec/site_packages
    (prefix/site_packages/"homebrew-mopidy-podcast.pth").write \
      "import site; site.addsitedir('#{site_dir}')\n"
  end

  test do
    mopidy = formula_opt_bin("mopidy/mopidy/mopidy")/"mopidy"
    assert_match "[podcast]", shell_output("#{mopidy} config")
  end
end
