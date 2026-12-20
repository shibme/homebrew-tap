cask "xipher" do
  version "1.34.3"
  sha256 arm:   "d305c9483a39603009d0a4f99c2f7079f688c085fcda5d4041c07dd039b2a576",
         intel: "285c7576cdac5b7a58b15bee2f43d69f3198dc1af4378e5209f9172a1cbb6c2b"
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
