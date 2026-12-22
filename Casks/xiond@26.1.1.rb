# Rebuild of the v26 release line with the current build workflow. Frozen: do not edit.
cask "xiond@26.1.1" do
  version "26.1.1"

  on_macos do
    on_arm do
      sha256 "e7a64a6fabfafd0ac6e263d5ba4dc19e7f97e0c86275b4d19d80a71c0531c180"
      url "https://github.com/burnt-labs/xion/releases/download/v#{version}/xiond_#{version}_darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "ebba642d7c03a848e0f3974e1434482b9b61a0d181b313b9b60aa85a668693ba"
      url "https://github.com/burnt-labs/xion/releases/download/v#{version}/xiond_#{version}_darwin_amd64.tar.gz"
    end
  end
  on_linux do
    on_arm do
      sha256 "5de0c55d25d128001468b4d4a6d1b94170cadf014996ef766443885e9b3e2db2"
      url "https://github.com/burnt-labs/xion/releases/download/v#{version}/xiond_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "21c5eaa0c03b677d6f8509e1efbee4cc9aa52403b885ff07022fd4bedd633a21"
      url "https://github.com/burnt-labs/xion/releases/download/v#{version}/xiond_#{version}_linux_amd64.tar.gz"
    end
  end

  name "xiond@26.1.1"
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
