class PerformRemotely < Formula
  desc "Reads your work tools on your own machine, for perform-remotely"
  homepage "https://github.com/clericuzzi/homebrew-perform-remotely"
  version "1.0.0"

  on_macos do
    on_arm do
      url "https://github.com/clericuzzi/homebrew-perform-remotely/releases/download/v1.0.0/perform-remotely_1.0.0_darwin_arm64.tar.gz"
      sha256 "3b34daf38049d96782ac5aa3331f7a84384d21f518d427990a1f96628e8568ad"
    end
    on_intel do
      url "https://github.com/clericuzzi/homebrew-perform-remotely/releases/download/v1.0.0/perform-remotely_1.0.0_darwin_amd64.tar.gz"
      sha256 "ccdd725966bb990dab7337691b6e41f3e287ab1ccf992d1f93e2530fe442636c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/clericuzzi/homebrew-perform-remotely/releases/download/v1.0.0/perform-remotely_1.0.0_linux_arm64.tar.gz"
      sha256 "7080872350017766cb4ddb6293a3255a597a19fd942ef03c3af1b8de67043f72"
    end
    on_intel do
      url "https://github.com/clericuzzi/homebrew-perform-remotely/releases/download/v1.0.0/perform-remotely_1.0.0_linux_amd64.tar.gz"
      sha256 "fbc8f2cc069d6a5649cb9267ddf47e718c7695ba710b7249347f177b9cca20d5"
    end
  end

  def install
    bin.install "perform-remotely"
  end

  def caveats
    <<~EOS
      Connect your Jira, link this computer, and keep it sending:
        perform-remotely connect jira
        perform-remotely login
        perform-remotely run
    EOS
  end

  test do
    system "#{bin}/perform-remotely", "version"
  end
end
