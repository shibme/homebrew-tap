cask "xipher" do
  version "1.34.1"
  sha256 arm:   "1b89274dd6bbce617e878f8cae77f1dd625f93c917ee7e39805a7995e1a784a3",
         intel: "b964206628bd6d5218523b0676a4e07c7dac787bf54aeb28f700b02968d2ada8"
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
