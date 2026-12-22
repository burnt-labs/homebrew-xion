# Rebuild of the v16 release line with the current build workflow. Frozen: do not edit.
cask "xiond@16.0.2" do
  version "16.0.2"

  on_macos do
    on_arm do
      sha256 "e3915ac000b87f9e914e8d227b4fc2d89eb549d6d64e064808091540031f05cf"
      url "https://github.com/burnt-labs/xion/releases/download/v#{version}/xiond_#{version}_darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "4f4bc17e1cdea109ef35173c8febee6e692349ab324d4fa48a605413028bc367"
      url "https://github.com/burnt-labs/xion/releases/download/v#{version}/xiond_#{version}_darwin_amd64.tar.gz"
    end
  end
  on_linux do
    on_arm do
      sha256 "b00d95a3fbf22fcb3d99262ab8f5262aa5c93e740273adc63087424912dac74c"
      url "https://github.com/burnt-labs/xion/releases/download/v#{version}/xiond_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "2e24afced483bf57c8c1c8356fc07a9389f0f1c14be7ab98d2ed03ad8e2506f3"
      url "https://github.com/burnt-labs/xion/releases/download/v#{version}/xiond_#{version}_linux_amd64.tar.gz"
    end
  end

  name "xiond@16.0.2"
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
