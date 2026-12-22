# Rebuild of the v6 release line with the current build workflow. Frozen: do not edit.
cask "xiond@6.1.2" do
  version "6.1.2"

  on_macos do
    on_arm do
      sha256 "231f101e8b07ded5c4090419b813de3948f977971c1153095d19bd1b521bffb0"
      url "https://github.com/burnt-labs/xion/releases/download/v#{version}/xiond_#{version}_darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "6e72e96461c7892af12fae7861f94c82698de49f2448ed702efb48cac1cb69a9"
      url "https://github.com/burnt-labs/xion/releases/download/v#{version}/xiond_#{version}_darwin_amd64.tar.gz"
    end
  end
  on_linux do
    on_arm do
      sha256 "a94c51fa9cb3c6bc5006fa5dedd96828e0fafab1d25f4236184d455c531e21cf"
      url "https://github.com/burnt-labs/xion/releases/download/v#{version}/xiond_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "998949768b3b8bdd0541d175d77e5aeef77b8a95d913d11afc2f417d703461e9"
      url "https://github.com/burnt-labs/xion/releases/download/v#{version}/xiond_#{version}_linux_amd64.tar.gz"
    end
  end

  name "xiond@6.1.2"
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
