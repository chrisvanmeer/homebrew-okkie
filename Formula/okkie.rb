class Okkie < Formula
  include Language::Python::Virtualenv

  desc "Convert text into okkie language"
  homepage "https://github.com/chrisvanmeer/okkie"
  url "https://github.com/chrisvanmeer/okkie/archive/refs/tags/v0.1.1.tar.gz"
  sha256 "68598e329a4cc0b85a6b39bf84dfe571bc9ed1091273f8b4807ebf12e1d6e1bc"
  license "MIT"

  depends_on "python3"

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_equal "hokkie 2 lokkie lokkie 4\n", shell_output("#{bin}/okkie hello")
  end
end
