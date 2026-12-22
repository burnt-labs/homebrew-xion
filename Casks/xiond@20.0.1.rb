# Rebuild of the v20 release line with the current build workflow. Frozen: do not edit.
cask "xiond@20.0.1" do
  version "20.0.1"

  on_macos do
    on_arm do
      sha256 "07d128987e9d23e27b21ae43cb3bf7316aebc441e9f022d790233ea8e15b9ac6"
      url "https://github.com/burnt-labs/xion/releases/download/v#{version}/xiond_#{version}_darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "e0742493c8bce75b9d81daba775fccefe2a6fc23d26b2c9130935727d0eb7aa2"
      url "https://github.com/burnt-labs/xion/releases/download/v#{version}/xiond_#{version}_darwin_amd64.tar.gz"
    end
  end
  on_linux do
    on_arm do
      sha256 "bec57b50820f7b89f869bdd68d265a3ecfedef1fd306a8a3e534ef88912be316"
      url "https://github.com/burnt-labs/xion/releases/download/v#{version}/xiond_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "94c9d6b58302bf9e35067e5a2ef510513393d52b97e226067e9a75c7678a9c09"
      url "https://github.com/burnt-labs/xion/releases/download/v#{version}/xiond_#{version}_linux_amd64.tar.gz"
    end
  end

  name "xiond@20.0.1"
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
