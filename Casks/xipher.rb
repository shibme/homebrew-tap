cask "xipher" do
  version "1.34.2"
  sha256 arm:   "eeaa1c00dda17d9f229ff6e62dc8be82ceb4c70e050d5bfcff97050859a9e7c5",
         intel: "34c27c3dbefddf228fcb7961a41a16885b6fe109777076f06f794dd24a1e8910"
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
