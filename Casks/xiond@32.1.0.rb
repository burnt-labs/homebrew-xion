# Rebuild of the v32 release line with the current build workflow. Frozen: do not edit.
cask "xiond@32.1.0" do
  version "32.1.0"

  on_macos do
    on_arm do
      sha256 "916d20fa18c79f5d8779010e1c3f3f6a7158ff0e329aaff3dbef74095d2dcd5d"
      url "https://github.com/burnt-labs/xion/releases/download/v#{version}/xiond_#{version}_darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "60ed8fec1dc7e5c8628530151fea03c5a8ce668c0263007b06e5016a165da433"
      url "https://github.com/burnt-labs/xion/releases/download/v#{version}/xiond_#{version}_darwin_amd64.tar.gz"
    end
  end
  on_linux do
    on_arm do
      sha256 "56b032d27abe8835098664ba44a98ae6efce50f7b5edbd5c70334b0b53b43e30"
      url "https://github.com/burnt-labs/xion/releases/download/v#{version}/xiond_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "e0a3ef7b762584ec1710e9e6e6405845ff9e3529d3159c94515c559cb31366b0"
      url "https://github.com/burnt-labs/xion/releases/download/v#{version}/xiond_#{version}_linux_amd64.tar.gz"
    end
  end

  name "xiond@32.1.0"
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
