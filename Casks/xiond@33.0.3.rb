# Rebuild of the v33 release line with the current build workflow. Frozen: do not edit.
cask "xiond@33.0.3" do
  version "33.0.3"

  on_macos do
    on_arm do
      sha256 "daad806b5a7900d95e27aeea541973531ad418016b30d35378a7abaaf15190b5"
      url "https://github.com/burnt-labs/xion/releases/download/v#{version}/xiond_#{version}_darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "f746f15511313f88a5d498fffed3aeaa739b8f3c6be428ddfe87bab9db34dd4e"
      url "https://github.com/burnt-labs/xion/releases/download/v#{version}/xiond_#{version}_darwin_amd64.tar.gz"
    end
  end
  on_linux do
    on_arm do
      sha256 "2049fdd601ac0ac6cb8014d3995cc0634a1dceb4203a293ca9d9b7ba79374b99"
      url "https://github.com/burnt-labs/xion/releases/download/v#{version}/xiond_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "0a7498f62cf20332057666764ab55fdd7eb4e4fbcb0ea94407393529b303087b"
      url "https://github.com/burnt-labs/xion/releases/download/v#{version}/xiond_#{version}_linux_amd64.tar.gz"
    end
  end

  name "xiond@33.0.3"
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
