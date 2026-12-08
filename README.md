# homebrew-tap

Tap pessoal de apps macOS do [aolivma](https://github.com/aolivma).

## Gaia

Canva infinito para gerenciar múltiplos agentes de IA. Requer macOS 12 ou superior.

```bash
brew tap aolivma/tap
brew trust --cask aolivma/tap/gaia
brew install --cask gaia
```

O app não é assinado nem notarizado pela Apple; o cask remove o atributo de
quarentena. Se o macOS ainda bloquear o app, execute:

```bash
xattr -dr com.apple.quarantine "/Applications/gaia.app"
```

Atualizar:

```bash
brew upgrade --cask gaia
```

Desinstalar:

```bash
brew uninstall --cask gaia        # preserva os dados (~/.gaia)
brew uninstall --zap --cask gaia  # remove também os dados
```

## Bolso

Gerenciador de área de transferência local-first. Requer macOS 13 ou superior.

```bash
brew tap aolivma/tap
brew trust --cask aolivma/tap/bolso
brew install --cask bolso
```

O cask abre o Bolso automaticamente ao final da instalação. O app não é
notarizado pela Apple e o cask remove o atributo de quarentena; se o macOS
ainda bloquear o app, execute:

```bash
xattr -dr com.apple.quarantine /Applications/Bolso.app
```

Atualizar:

```bash
brew upgrade --cask bolso
```

Desinstalar:

```bash
brew uninstall --cask bolso       # preserva o histórico
brew uninstall --zap --cask bolso # remove também os dados
```

## Homebrew 6+

Taps de terceiros exigem confiança explícita. Os comandos acima já incluem
`brew trust --cask`; alternativamente, `brew install --cask aolivma/tap/<app>`
confia apenas naquele cask, sem confiar no tap inteiro.
