class Okkie < Formula
  include Language::Python::Virtualenv

  desc "Convert text into okkie language"
  homepage "https://github.com/chrisvanmeer/okkie"
  url "https://github.com/chrisvanmeer/okkie/archive/refs/tags/v0.1.1.tar.gz"
  sha256 "7c04e3d5d8e5f258d88a743cb71c0d985b68dd6c9ed954f0b7c3907a16c8b63d"
  license "MIT"

  depends_on "python3"

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_equal "hokkie 2 lokkie lokkie 4\n", shell_output("#{bin}/okkie hello")
  end
end
