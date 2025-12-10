# How to upgrade

Here are the main ways to upgrade a specific tool that you use with npx:

## For globally installed packages

```bash
npm update -g <package-name>
```

Or to get the latest version:

```bash
npm install -g <package-name>@latest
```

Examples:

```bash
npm update -g typescript
npm install -g @angular/cli@latest
```

## For tools you run directly with npx

Most tools run via npx (like `create-react-app`, `create-next-app`) are meant to always use the latest version. npx will automatically download the latest version each time you run it:

```bash
npx create-react-app@latest my-app
npx create-next-app@latest my-app
```

## Force npx to use latest version

If npx is using a cached version, you can force it to download the latest:

```bash
npx <package-name>@latest
```

## Clear npx cache to force fresh download

```bash
# Clear entire npx cache
rm -rf ~/.npm/_npx/

# Or clear npm cache entirely
npm cache clean --force
```

## Check current vs latest version

```bash
# Check current version
npm list -g <package-name>

# Check latest available version
npm view <package-name> version

# Or check what npx would use
npx <package-name> --version
```

## For development dependencies in projects

If the tool is in your project's `package.json`:

```bash
npm update <package-name>
# or
npm install <package-name>@latest
```

The key thing to remember is that many tools accessed via npx (especially create-* tools) are designed to always pull the latest version, so you typically don't need to manually upgrade them.

## Reinstall global npm packages

There are several ways to reinstall all your global npm packages after upgrading Node.js with mise:

## Method 1: Use npm-reinstall-global (easiest)

```bash
# Install the helper tool
npm install -g npm-reinstall-global

# Reinstall all global packages
npm-reinstall-global
```

## Method 2: Manual backup and restore

```bash
# Before upgrading Node, save your global packages list
npm list -g --depth=0 --json > global-packages.json

# After upgrading Node, reinstall from the list
npm install -g $(cat global-packages.json | jq -r '.dependencies | keys | .[]')
```

Or if you don't have `jq`:

```bash
# Save package names to a simple text file
npm list -g --depth=0 --parseable --silent | grep node_modules | awk -F/ '{print $NF}' > global-packages.txt

# Reinstall from the list
cat global-packages.txt | xargs npm install -g
```

## Method 3: Use mise's built-in support

Some mise plugins support package migration, but for Node.js you'll need to handle npm packages separately:

```bash
# After installing new Node version with mise
# Get the old Node version's global modules path
old_version="18.19.0"  # replace with your old version
old_modules="$HOME/.local/share/mise/installs/node/$old_version/lib/node_modules"

# List packages from old installation
ls "$old_modules" | grep -v npm | xargs npm install -g
```

## Method 4: One-liner for quick reinstall

If you just want to reinstall common tools:

```bash
npm install -g npm typescript ts-node nodemon create-react-app @angular/cli @vue/cli eslint prettier
```

## Pro tip: Create a setup script

Create a file like `npm-globals.sh`:

```bash
#!/bin/bash
# My essential global npm packages
npm install -g \
  npm@latest \
  typescript \
  ts-node \
  nodemon \
  create-react-app \
  @angular/cli \
  eslint \
  prettier \
  serve \
  http-server
```

Then run `chmod +x npm-globals.sh && ./npm-globals.sh` after any Node upgrade.

## Check what was installed

```bash
# Verify your packages are back
npm list -g --depth=0
```

Method 1 with `npm-reinstall-global` is usually the easiest since it handles everything automatically.
