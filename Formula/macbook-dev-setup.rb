class MacbookDevSetup < Formula
  desc "Set up a macOS development workstation"
  homepage "https://github.com/ngominhtrungcmag/macbook-dev-setup-2026"
  url "https://github.com/ngominhtrungcmag/macbook-dev-setup-2026/releases/download/v0.7.0/macbook-dev-setup-v0.7.0.tar.gz"
  version "0.7.0"
  sha256 "43d3f0c72119861a730f784c76c4621eb04c7e8901b141d17f7bd44c9e1d6806"
  license "MIT"

  depends_on :macos

  def install
    libexec.install "install.sh" => "macbook-dev-setup"
    libexec.install "Brewfile", "scripts", "profiles", "extensions", "dotfiles"
    bin.write_exec_script libexec/"macbook-dev-setup"
  end

  test do
    output = shell_output("#{bin}/macbook-dev-setup --dry-run --mode frontend")
    assert_match "Mode: frontend", output
    assert_match "profiles/frontend.Brewfile", output
    assert_match "Runtime: mise install node@26", output
  end
end
