class GitUndone < Formula
  include Language::Python::Virtualenv

  desc "List the lines a Git branch added and later took back out"
  homepage "https://github.com/elamaran11/git-undone"
  url "https://github.com/elamaran11/git-undone/archive/refs/tags/v0.2.1.tar.gz"
  sha256 "2c7254b24b74649129657e54462956bef42f3ff88bd3f19dcefe985efd695c5c"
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
