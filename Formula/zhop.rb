class Zhop < Formula
  desc "Named directory bookmarks for your shell"
  homepage "https://github.com/DavidAsrorxonov/zhop"
  version "0.1.1"
  license "MIT"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/DavidAsrorxonov/zhop/releases/download/v0.1.1/zhop-0.1.1-aarch64-apple-darwin.tar.gz"
      sha256 "c5c05170e44c00e538a98fc0770dfb94285f02d414b04c3161773cce56c6388d"
    end
    on_intel do
      url "https://github.com/DavidAsrorxonov/zhop/releases/download/v0.1.1/zhop-0.1.1-x86_64-apple-darwin.tar.gz"
      sha256 "eb5e7c7f56ea0a1ccc59fa8ace2a4616970fd857b21e258530f768ab37b53cdf"
    end
  end

  def install
    bin.install "zhop"
  end

  def caveats
    <<~EOS
      To jump with `zhop <name>`, add one line to your shell config and open a new terminal:
        bash: eval "$(zhop init bash)"   (in ~/.bash_profile)
        zsh:  eval "$(zhop init zsh)"    (in ~/.zshrc, after compinit)
    EOS
  end

  test do
    ENV["HOME"] = testpath
    ENV["XDG_CONFIG_HOME"] = testpath/"config"

    assert_match "zhop #{version}", shell_output("#{bin}/zhop --version")

    (testpath/"proj").mkpath
    system bin/"zhop", "add", "demo", testpath/"proj"
    assert_equal (testpath/"proj").realpath.to_s, shell_output("#{bin}/zhop path demo").strip
    assert_match "demo", shell_output("#{bin}/zhop list --names")
  end
end
