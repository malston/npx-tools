# Node

```sh
node -v
```

Here's how to upgrade Node.js using mise:

## Install/upgrade to latest Node.js version

```bash
# Install the latest stable version
mise install node@latest

# Set it as the global default
mise use -g node@latest
```

## Install specific version

```bash
# Install a specific version
mise install node@20.11.0
mise use -g node@20.11.0
```

## Check available versions

```bash
# List all available Node.js versions
mise ls-remote node

# List installed versions
mise ls node
```

## Upgrade existing installation

```bash
# Check current version
mise current node

# Install latest and switch to it
mise install node@latest
mise use -g node@latest

# Or upgrade in current project
mise use node@latest
```

## Project-specific version

```bash
# Set Node version for current project (creates/updates .mise.toml)
mise use node@20.11.0

# Or edit .mise.toml directly:
echo 'node = "20.11.0"' >> .mise.toml
```

## Useful commands for managing versions

```bash
# See what versions are active
mise current

# Remove old version
mise uninstall node@18.19.0

# Reshim (rebuild shims after installing new version)
mise reshim
```

## Auto-upgrade workflow

```bash
# Check current version
node --version

# See latest available
mise ls-remote node | head -5

# Install and switch to latest
mise install node@latest
mise use -g node@latest

# Verify upgrade
node --version
```

After upgrading, you may want to reinstall global npm packages:

```bash
# List global packages from old version first
npm list -g --depth=0

# Then reinstall them after upgrade
npm install -g <package-names>
```

The `mise use -g` command sets the global default, while `mise use` (without -g) sets it for the current project.

## Node packages

You can check what tools you've installed globally with `npx` using several approaches:

## List globally installed npm packages

```bash
npm list -g --depth=0
```

This shows all globally installed npm packages, which are available through npx.

## Check specific tools

```bash
npx --version <package-name>
```

For example:

```bash
npx --version create-react-app
npx --version typescript
```

## List packages in npm cache

```bash
npm cache ls
```

This shows packages that have been cached locally, including those run via npx.

## Check npx cache specifically

npx caches packages after first use. You can see what's cached in:

```bash
ls ~/.npm/_npx/
```

## For packages installed via npx create-* commands

Many tools installed via `npx create-*` don't persist globally. They run once and create projects. To see if you have these tools available:

```bash
which create-react-app
which create-next-app
# etc.
```

## Verify a tool is available

```bash
npx <package-name> --help
```

This will either run the tool (if available) or prompt to install it.

The most reliable method is `npm list -g --depth=0` since npx primarily uses globally installed npm packages, though it can also download and run packages on-demand.
