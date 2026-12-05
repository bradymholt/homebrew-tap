# bradymholt/homebrew-tap

Homebrew formulae by [@bradymholt](https://github.com/bradymholt).

```bash
brew tap bradymholt/tap
```

## Formulae

| Formula | Description |
| --- | --- |
| [shipyard](#shipyard) | Local dashboard for your Git branches and GitHub pull requests |

## shipyard

[Shipyard](https://github.com/bradymholt/shipyard)

```bash
brew install bradymholt/tap/shipyard
brew services start shipyard
```

Then open http://localhost:4321. Stop it with `brew services stop shipyard`; logs are in `$(brew --prefix)/var/log/shipyard.{out,err}.log`.
