class GitUndone < Formula
  include Language::Python::Virtualenv

  desc "List the lines a Git branch added and later took back out"
  homepage "https://github.com/elamaran11/git-undone"
  url "https://github.com/elamaran11/git-undone/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "6cb1f84d4151b570c7cb1e26e1ef696c1d3a9eec882ce8170a025c32624478c2"
  license "MIT"

  depends_on "python@3.15"

  def install
    virtualenv_install_with_resources
  end

  test do
    system "git", "init", "-b", "main"
    system "git", "config", "user.name", "Test"
    system "git", "config", "user.email", "test@example.com"
    (testpath/"app.txt").write "start\n"
    system "git", "add", "app.txt"
    system "git", "commit", "-m", "Start"
    system "git", "switch", "-c", "feature"
    (testpath/"app.txt").atomic_write "start\nsafety check\n"
    system "git", "commit", "-am", "Add check"
    (testpath/"app.txt").atomic_write "start\n"
    system "git", "commit", "-am", "Tidy up"
    assert_match "safety check", shell_output("#{bin}/git-undone --base main")
  end
end
