# Rebuild of the v25 release line with the current build workflow. Frozen: do not edit.
cask "xiond@25.1.1" do
  version "25.1.1"

  on_macos do
    on_arm do
      sha256 "fd0ce222cfd2ce27a05f8b9908c69a3f0bc080ff37d7015f84dbdbd2e071709a"
      url "https://github.com/burnt-labs/xion/releases/download/v#{version}/xiond_#{version}_darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "567d43c9c4003636292576edcdd106c4994243843f7ed821f0a5c898bdce20bb"
      url "https://github.com/burnt-labs/xion/releases/download/v#{version}/xiond_#{version}_darwin_amd64.tar.gz"
    end
  end
  on_linux do
    on_arm do
      sha256 "cf1f0a22e999c020d9c585a6d496eab4f54ac0c76c1c1deeff80511839bbd68e"
      url "https://github.com/burnt-labs/xion/releases/download/v#{version}/xiond_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "b5e6da601e64f19fa264039ed8c70c9df9e52d2502fe7aaf538f6b9805f60aa5"
      url "https://github.com/burnt-labs/xion/releases/download/v#{version}/xiond_#{version}_linux_amd64.tar.gz"
    end
  end

  name "xiond@25.1.1"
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
