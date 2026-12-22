# Rebuild of the v34 release line with the current build workflow. Frozen: do not edit.
cask "xiond@34.0.1" do
  version "34.0.1"

  on_macos do
    on_arm do
      sha256 "8ce3a93f73c27aa69e6f969d849fd8fe8cfc13bc42f7a5c0e78aad5f89013207"
      url "https://github.com/burnt-labs/xion/releases/download/v#{version}/xiond_#{version}_darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "73972547ab99bbe81f860c40147cf91b74d91f51a136af48153580ad7a8cf2fd"
      url "https://github.com/burnt-labs/xion/releases/download/v#{version}/xiond_#{version}_darwin_amd64.tar.gz"
    end
  end
  on_linux do
    on_arm do
      sha256 "50971b04549f63c6e04aed1ad2adbfaad7e921fb601d5537c7c8e52fd5644087"
      url "https://github.com/burnt-labs/xion/releases/download/v#{version}/xiond_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "6927a485ce5a91b6a110b269b290ab3d5c78a90aee2d0465632bf63f64286e68"
      url "https://github.com/burnt-labs/xion/releases/download/v#{version}/xiond_#{version}_linux_amd64.tar.gz"
    end
  end

  name "xiond@34.0.1"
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
