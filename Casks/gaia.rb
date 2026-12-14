cask "gaia" do
  version "0.4.0"
  sha256 "a25aa7aa3e3fbeecd54bf145a5151a9fb676728b7eaf291d96ab5c2cdbd63ad0"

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
