# Rebuild of the v7 release line with the current build workflow. Frozen: do not edit.
cask "xiond@7.0.2" do
  version "7.0.2"

  on_macos do
    on_arm do
      sha256 "01cc8c41b6dd46ae3f9d40dcc71cc6af59d52b9c5ed723247e3d1e17c297581f"
      url "https://github.com/burnt-labs/xion/releases/download/v#{version}/xiond_#{version}_darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "315638b1a015707a3ea8e4625e52a9dc6faf833d1e7821e7bb80e2a6e5256aa3"
      url "https://github.com/burnt-labs/xion/releases/download/v#{version}/xiond_#{version}_darwin_amd64.tar.gz"
    end
  end
  on_linux do
    on_arm do
      sha256 "8a1b04138037371079ba0b8af54966db6bd0104d7c27227eeac38c56d57654e6"
      url "https://github.com/burnt-labs/xion/releases/download/v#{version}/xiond_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "07999a0c86d8fff4410704cc6741b28b6c6c43cbf0dbb4d1645c7a62e3a2b02b"
      url "https://github.com/burnt-labs/xion/releases/download/v#{version}/xiond_#{version}_linux_amd64.tar.gz"
    end
  end

  name "xiond@7.0.2"
  desc "Xiond is the Cosmos SDK based blockchain cli/daemon for the Xion Network."
  homepage "https://xion.burnt.com/"

  livecheck do
    skip "Legacy release."
  end

  binary "xiond"

  postflight do
    if OS.mac?
      system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{staged_path}/xiond"]
    end
  end

  zap :not_required
end
