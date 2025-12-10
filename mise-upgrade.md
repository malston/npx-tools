# Mise upgrade

## Upgrade all tools to latest versions

```bash
# Upgrade all installed tools
mise upgrade
```

## Upgrade specific tools

```bash
# Upgrade just Node.js
mise upgrade node

# Upgrade multiple specific tools
mise upgrade node python go
```

## Check what updates are available

```bash
# See current versions vs latest available
mise outdated

# See current active versions
mise current
```

## Install latest versions and switch to them

```bash
# Install latest version of all your tools
mise install

# Or for specific tools
mise install node@latest python@latest go@latest
```

## Upgrade and set as global default

```bash
# Upgrade and set as global default
mise use -g node@latest python@latest go@latest java@latest
```

## Complete upgrade workflow

```bash
# 1. Check what's outdated
mise outdated

# 2. Upgrade everything
mise upgrade

# 3. Verify current versions
mise current

# 4. Clean up old versions (optional)
mise prune
```

## Clean up old versions

```bash
# Remove unused versions to save space
mise prune

# Or remove specific old versions
mise uninstall node@18.19.0
```

## Update mise itself

```bash
# Update mise to latest version
# mise self-update <-- doesn't exist (use brew)

# Or if installed via brew
brew upgrade mise
```

## Batch upgrade common tools

```bash
# For your languages, upgrade all at once
mise use -g \
  node@latest \
  python@latest \
  go@latest \
  java@latest
```

## Check after upgrade

```bash
# Verify everything is working
node --version
python --version
go version
java --version

# See all active versions
mise current
```

The `mise upgrade` command is the simplest way to update everything at once. The `mise outdated` command is helpful to see what needs updating before you run the upgrade.
