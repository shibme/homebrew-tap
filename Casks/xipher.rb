cask "xipher" do
  version "2.0.0"
  sha256 arm:   "e99fdf94f8082079b343861141073a637a2d6d5a661982c5ef2977f558204b64",
         intel: "9080a6a550fb61b17cb69174b047d581a94ec2a3d71ab384daa804fc356c5e50"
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
