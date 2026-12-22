# Rebuild of the v14 release line with the current build workflow. Frozen: do not edit.
cask "xiond@14.1.3" do
  version "14.1.3"

  on_macos do
    on_arm do
      sha256 "c2927f2cc6c6444f50b955ba60e57b85e8efdac8f5d8bf774c5d2f7615782b3d"
      url "https://github.com/burnt-labs/xion/releases/download/v#{version}/xiond_#{version}_darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "a4e42aacd654676cd7fd8b3e56656edfb30eed3176b00a6389bb62efdf3e3067"
      url "https://github.com/burnt-labs/xion/releases/download/v#{version}/xiond_#{version}_darwin_amd64.tar.gz"
    end
  end
  on_linux do
    on_arm do
      sha256 "67004668d78102a5c0e7505572d7c5955cb367eda10ce38a4673f0a21ea834fc"
      url "https://github.com/burnt-labs/xion/releases/download/v#{version}/xiond_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "b362fc833b86a3632710e4bf9e30427a805798d917987472a55e3660390fd0ad"
      url "https://github.com/burnt-labs/xion/releases/download/v#{version}/xiond_#{version}_linux_amd64.tar.gz"
    end
  end

  name "xiond@14.1.3"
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
