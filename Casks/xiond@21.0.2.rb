# Rebuild of the v21 release line with the current build workflow. Frozen: do not edit.
cask "xiond@21.0.2" do
  version "21.0.2"

  on_macos do
    on_arm do
      sha256 "fa4ee6e87a30d53c9d0405f3f7820747a3c44f97882b9463b7cb2ff8fe7491e7"
      url "https://github.com/burnt-labs/xion/releases/download/v#{version}/xiond_#{version}_darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "1fc29ce7c81d602c6daf34ef28bbbc28034e86da813cf9e57f192e6acd6998fb"
      url "https://github.com/burnt-labs/xion/releases/download/v#{version}/xiond_#{version}_darwin_amd64.tar.gz"
    end
  end
  on_linux do
    on_arm do
      sha256 "53b4a5fb6477fe311e2a19d08696a16f2c2a87dae55c42b150ecdcdcac706294"
      url "https://github.com/burnt-labs/xion/releases/download/v#{version}/xiond_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "2ac1561bd88b5a0fc4854c346f58ac3b3779e80b09b5b7cec59c0c0ed531fc6a"
      url "https://github.com/burnt-labs/xion/releases/download/v#{version}/xiond_#{version}_linux_amd64.tar.gz"
    end
  end

  name "xiond@21.0.2"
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
