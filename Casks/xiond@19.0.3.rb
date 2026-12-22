# Rebuild of the v19 release line with the current build workflow. Frozen: do not edit.
cask "xiond@19.0.3" do
  version "19.0.3"

  on_macos do
    on_arm do
      sha256 "20ecc0a07875d50018d6e68193e67a0dd650f9597be233bebe4e851dd601eb0e"
      url "https://github.com/burnt-labs/xion/releases/download/v#{version}/xiond_#{version}_darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "5185bcc0a04bcc290644b13d4bf31e87d8764140604f521105d522a7448c9b4b"
      url "https://github.com/burnt-labs/xion/releases/download/v#{version}/xiond_#{version}_darwin_amd64.tar.gz"
    end
  end
  on_linux do
    on_arm do
      sha256 "55767d43a04a610515a850fbdcfc1510e8337233d0563be1b7ecc318a2ad0330"
      url "https://github.com/burnt-labs/xion/releases/download/v#{version}/xiond_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "999f2d3e7ef50d4bd91f59708742d43123302bd215e1556cad8213c94b0fa7e3"
      url "https://github.com/burnt-labs/xion/releases/download/v#{version}/xiond_#{version}_linux_amd64.tar.gz"
    end
  end

  name "xiond@19.0.3"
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
