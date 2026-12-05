# bradymholt/homebrew-tap

Homebrew formulae for [Shipyard](https://github.com/bradymholt/shipyard).

## Install

```bash
brew install bradymholt/tap/shipyard
```

## Run at login

```bash
brew services start shipyard
```

Then open http://localhost:4321. Stop it with `brew services stop shipyard`; logs are in `$(brew --prefix)/var/log/shipyard.{out,err}.log`.
