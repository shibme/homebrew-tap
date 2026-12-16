cask "xipher" do
  version "1.34.0"
  sha256 arm:   "3adf56dce8701f5eb7175778b537b099af5f41ae109886c028f5cab5789969ed",
         intel: "f83729100526da837bf27ac41e252c8634e26e4474a5545447f97c22a5b48f7b"
  arch arm: "arm64", intel: "amd64"
  url "https://github.com/shibme/xipher/releases/download/v#{version}/xipher_darwin_#{arch}.zip"
  name "Xipher"
  desc "Xipher is a curated collection of cryptographic primitives put together to perform key/password based asymmetric encryption."
  homepage "https://xipher.org"
  binary "xipher"
  bash_completion "completions/xipher.bash"
  zsh_completion "completions/_xipher"
  fish_completion "completions/xipher.fish"
  preflight_steps do
    on_macos do
      run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "xipher"], chdir: "."
    end
  end
end
