# Here's how to transition from Homebrew Java to mise-managed Java

## 1. Check what you currently have

```bash
# See Homebrew Java installations
brew list | grep java
brew list | grep openjdk

# Check current Java version and location
java -version
which java
echo $JAVA_HOME
```

## 2. Install Java with mise

```bash
# See available Java versions
mise ls-remote java

# Install latest LTS (usually Java 21)
mise install java@21

# Or install specific version
mise install java@17
mise install java@11

# Set as global default
mise use -g java@21
```

## 3. Remove Homebrew Java (optional but recommended)

```bash
# List Java-related packages
brew list | grep -E "(java|openjdk)"

# Remove them (example packages)
brew uninstall openjdk
brew uninstall openjdk@17
brew uninstall openjdk@11
brew uninstall java

# Clean up any lingering symlinks
brew cleanup
```

## 4. Update your shell configuration

Remove any Java-related exports from your shell config files:

```bash
# Check your shell config files for Java exports
grep -n "JAVA_HOME\|java" ~/.zshrc ~/.bash_profile ~/.bashrc 2>/dev/null

# Edit the files to remove lines like:
# export JAVA_HOME=/opt/homebrew/opt/openjdk/libexec/openjdk.jdk/Contents/Home
# export PATH="/opt/homebrew/opt/openjdk/bin:$PATH"
```

## 5. Reload your shell and verify

```bash
# Reload shell configuration
source ~/.zshrc  # or ~/.bash_profile

# Verify mise is managing Java
mise current java
java -version
which java
echo $JAVA_HOME

# Should show something like:
# ~/.local/share/mise/installs/java/21/bin/java
```

## 6. Handle project-specific versions

```bash
# For projects that need specific Java versions
cd /path/to/your/project
mise use java@17  # Creates .mise.toml in project

# Or manually create .mise.toml:
echo 'java = "17"' > .mise.toml
```

## 7. Common gotchas and fixes

```bash
# If Java isn't found after switching
mise reshim

# If JAVA_HOME isn't set correctly
mise exec java -- echo $JAVA_HOME

# Check mise shims are in PATH
echo $PATH | grep mise
```

## 8. Verify everything works

```bash
# Test Java
java -version
javac -version

# Test Maven/Gradle if you use them
mvn --version
gradle --version

# Check mise status
mise doctor
```

## Alternative: Keep both temporarily

If you want to test mise first:

```bash
# Install with mise but don't remove Homebrew yet
mise install java@21
mise use java@21

# Test your projects work
# Once confident, remove Homebrew Java
```

The key is making sure mise's shims directory (`~/.local/share/mise/shims`) comes before Homebrew's paths in your `$PATH`.
