cask "gaia" do
  version "0.6.0"
  sha256 "e34b86ba34eb3b3462ae5c660011b90e15f1cdf0b2f0058944c6b64670501309"

  url "https://github.com/aolivma/homebrew-tap/releases/download/gaia-v#{version}/gaia-#{version}-macos-universal.zip"
  name "Gaia"
  desc "Canva infinito para gerenciar múltiplos agentes de IA"
  homepage "https://github.com/olanta/gaia"

  depends_on macos: :monterey

  app "gaia.app"

  # O app é assinado ad-hoc (sem Developer ID/notarização); removemos a
  # quarentena para o Gatekeeper não bloquear a primeira abertura.
  postflight do
    system_command "/usr/bin/xattr",
                   args:         ["-r", "-d", "com.apple.quarantine", "#{appdir}/gaia.app"],
                   must_succeed: false,
                   print_stderr: false
  end

  uninstall quit: "com.wails.gaia"

  zap trash: [
    "~/.gaia",
    "~/Library/Application Support/gaia",
    "~/Library/Caches/com.wails.gaia",
    "~/Library/Preferences/com.wails.gaia.plist",
    "~/Library/Saved Application State/com.wails.gaia.savedState",
    "~/Library/WebKit/com.wails.gaia",
  ]

  caveats <<~EOS
    O Gaia é distribuído sem assinatura Developer ID nem notarização da Apple.
    Este cask remove a quarentena na instalação. Se o macOS ainda bloquear:
      xattr -dr com.apple.quarantine "/Applications/gaia.app"
  EOS
end
