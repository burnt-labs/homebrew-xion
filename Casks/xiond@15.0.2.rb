# Rebuild of the v15 release line with the current build workflow. Frozen: do not edit.
cask "xiond@15.0.2" do
  version "15.0.2"

  on_macos do
    on_arm do
      sha256 "8f07a84ee418b0ad00fdb3a3b80015b2695c42f5b06921dd6b84c0ba0e7ec4f6"
      url "https://github.com/burnt-labs/xion/releases/download/v#{version}/xiond_#{version}_darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "5080de514c7676dcb80e164f4dc7c991c9c97ad647f80b1620de310d9f7d279f"
      url "https://github.com/burnt-labs/xion/releases/download/v#{version}/xiond_#{version}_darwin_amd64.tar.gz"
    end
  end
  on_linux do
    on_arm do
      sha256 "30056fd7156a532e5f28e3d2c69755dace1a3c12dcc6f7d1b59bdae9c62f994e"
      url "https://github.com/burnt-labs/xion/releases/download/v#{version}/xiond_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "2cd055c88decb5adf7599b57cfd42bdc80ca31f9cc1a4ed9e7a34796d2bb4cbb"
      url "https://github.com/burnt-labs/xion/releases/download/v#{version}/xiond_#{version}_linux_amd64.tar.gz"
    end
  end

  name "xiond@15.0.2"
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
