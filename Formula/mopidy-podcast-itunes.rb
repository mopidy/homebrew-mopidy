class MopidyPodcastItunes < Formula
  include Language::Python::Virtualenv

  desc "Apple iTunes Store podcast directory for Mopidy-Podcast"
  homepage "https://github.com/tkem/mopidy-podcast-itunes"
  url "https://files.pythonhosted.org/packages/b3/2b/af399cb2ab12bb3a64bd9b943a21bbca57dcfdd37cf8b6eba1751deab9bb/mopidy_podcast_itunes-4.0.0.tar.gz"
  sha256 "9e3ed0c9fc265e3e9b3c65fa90899d4cc3d88248619c13802467fac6392749d5"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/mopidy/homebrew-mopidy/releases/download/mopidy-podcast-itunes-4.0.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe: "55cdb0797795d29643b4297e29f979d74821f6c821785e57f4b8663dafe20aa3"
  end

  depends_on "mopidy/mopidy/mopidy"
  depends_on "mopidy/mopidy/mopidy-podcast"
  # The Python version must match the mopidy formula's.
  depends_on "python@3.14"

  pypi_packages exclude_packages: %w[mopidy mopidy-podcast]

  resource "certifi" do
    url "https://files.pythonhosted.org/packages/a3/c2/24167ea9858356b47a87a50d39908bfdb72ceeefe0041586e704e5376b3a/certifi-2026.7.22.tar.gz"
    sha256 "741e2c3b351ddf169a738da9f2c048608ff7f2c5cc02f1ebc6b118bb090d5d55"
  end

  resource "charset-normalizer" do
    url "https://files.pythonhosted.org/packages/e5/3f/143b048436775b0f76ac3eec145c019e8173ccc2885c8f20319b996d5e83/charset_normalizer-3.5.1.tar.gz"
    sha256 "6117b84ea48435e5356dc737f5121485c30920ba43375fa7b434fd753df0eac3"
  end

  resource "idna" do
    url "https://files.pythonhosted.org/packages/5f/f7/abb373e5757eaec4b922b92f97ec8d6d7e057cf06778247604fbc4e7c3f3/idna-3.19.tar.gz"
    sha256 "5e0811a4383b21dc5838069f801c4fb62113b7447663d2530d2bd6e77b49bf15"
  end

  resource "requests" do
    url "https://files.pythonhosted.org/packages/ac/c3/e2a2b89f2d3e2179abd6d00ebd70bff6273f37fb3e0cc209f48b39d00cbf/requests-2.34.2.tar.gz"
    sha256 "f288924cae4e29463698d6d60bc6a4da69c89185ad1e0bcc4104f584e960b9ed"
  end

  resource "urllib3" do
    url "https://files.pythonhosted.org/packages/53/0c/06f8b233b8fd13b9e5ee11424ef85419ba0d8ba0b3138bf360be2ff56953/urllib3-2.7.0.tar.gz"
    sha256 "231e0ec3b63ceb14667c67be60f2f2c40a518cb38b03af60abc813da26505f4c"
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
