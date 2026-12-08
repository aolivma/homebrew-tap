cask "bolso" do
  version "2.0.0"
  # O workflow de release substitui :no_check pelo SHA-256 real do asset.
  sha256 :no_check

  url "https://github.com/aolivma/bolso/releases/download/v#{version}/Bolso-#{version}.zip",
      verified: "github.com/aolivma/bolso/"
  name "Bolso"
  desc "Gerenciador de área de transferência local-first para macOS"
  homepage "https://github.com/aolivma/bolso"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Bolso.app"

  uninstall quit: "com.bolso.app"

  # O app é assinado ad-hoc, sem Developer ID nem notarização. O Homebrew
  # removeu --no-quarantine, então limpamos o atributo aqui. Não falha a
  # instalação se o xattr não puder ser removido.
  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-r", "-d", "com.apple.quarantine", "{{appdir}}/Bolso.app"],
        must_succeed: false,
        print_stderr: false
  end

  zap trash: [
    "~/Library/Application Support/Bolso",
    "~/Library/Caches/com.bolso.app",
    "~/Library/LaunchAgents/com.bolso.app.login.plist",
    "~/Library/Preferences/com.bolso.app.plist",
    "~/Library/Saved Application State/com.bolso.app.savedState",
  ]

  caveats <<~EOS
    O Bolso é distribuído sem assinatura Developer ID nem notarização da Apple.
    Este cask remove a quarentena na instalação para que o app abra normalmente.
    Se o macOS ainda bloquear o app, execute:
      xattr -dr com.apple.quarantine "/Applications/Bolso.app"
  EOS
end
