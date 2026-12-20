# LLAMA CPP Recipes


## Installation

```bash
brew install llama.cpp
```

The server must listen on port `11435` (`lua/plugins/llama_vim.lua` points to it; llama.vim
only auto-enables when that port answers). The first run downloads the model (~3 GB for 3B),
so start it once by hand: `llama-server --fim-qwen-3b-default --port 11435`.

## How to create MacOS background service


### Create script

mkdir -p ~/bin
nano ~/bin/llama-server.sh

### Script Content

``` 
#!/bin/bash

# Ensure predictable PATH (launchd has a minimal environment)
export PATH="/opt/homebrew/bin:/usr/local/bin:/usr/bin:/bin"

# Presets: --fim-qwen-1.5b-default | --fim-qwen-3b-default | --fim-qwen-7b-default
exec llama-server --fim-qwen-3b-default --port 11435
```

### Make script executable

chmod +x ~/bin/llama-server.sh

### Create service

nano ~/Library/LaunchAgents/com.llama.server.plist

### Service Content

``` 
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN"
 "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <key>Label</key>
    <string>com.llama.server</string>

    <key>ProgramArguments</key>
    <array>
        <string>/Users/<yourusername>/bin/llama-server.sh</string>
    </array>

    <key>RunAtLoad</key>
    <true/>

    <key>KeepAlive</key>
    <true/>

    <key>StandardOutPath</key>
    <string>/Users/<yourusername>/Library/Logs/llama-server.out.log</string>

    <key>StandardErrorPath</key>
    <string>/Users/<yourusername>/Library/Logs/llama-server.err.log</string>
</dict>
</plist>
```

### Load service

launchctl bootstrap gui/$(id -u) ~/Library/LaunchAgents/com.llama.server.plist


### Verify service

launchctl list | grep com.llama.server
curl -s localhost:11435/health

### Stop service

launchctl bootout gui/$(id -u)/com.llama.server
