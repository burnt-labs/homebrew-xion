# Rebuild of the v24 release line with the current build workflow. Frozen: do not edit.
cask "xiond@24.0.1" do
  version "24.0.1"

  on_macos do
    on_arm do
      sha256 "dca250e7ec832228bb6c689d988d7772d5022774ce48a98d96908401f33540e0"
      url "https://github.com/burnt-labs/xion/releases/download/v#{version}/xiond_#{version}_darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "ed73e85f60a6cae736124cb150abaa6c53c670d58823300dba197221dd68eb55"
      url "https://github.com/burnt-labs/xion/releases/download/v#{version}/xiond_#{version}_darwin_amd64.tar.gz"
    end
  end
  on_linux do
    on_arm do
      sha256 "26432dbba9f9fc3574e5988b176dc951c9f9c734d63a4974ce70204bce12deed"
      url "https://github.com/burnt-labs/xion/releases/download/v#{version}/xiond_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "5b1c965b5284a8768e0f8e82fd427e1d0645c94b2198f37151898036f34e794b"
      url "https://github.com/burnt-labs/xion/releases/download/v#{version}/xiond_#{version}_linux_amd64.tar.gz"
    end
  end

  name "xiond@24.0.1"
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
