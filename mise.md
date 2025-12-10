# Mise

<https://mise.jdx.dev/walkthrough.html>

```sh
❯ cat ~/.config/mise/config.toml
[tools]
go = "latest"
java = "latest"
node = "latest"
python = "latest"
```

```sh
mise outdated --bump
```

```sh
mise use -g node@latest python@latest go@latest java@latest
```
