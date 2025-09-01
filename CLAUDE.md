# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

translator.nvim is a Neovim plugin that provides AI-powered translation using OpenAI's GPT models. It features real-time streaming translation, automatic language detection, and a beautiful floating window UI.

## Architecture

The plugin follows a modular structure:
- `init.lua`: Main entry point with setup function, visual selection handling, and debounced translation
- `api.lua`: OpenAI API integration for translation and language detection
- `config.lua`: Configuration management with default settings
- `ui.lua`: Floating window UI using nui.nvim library
- `utils.lua`: Utility functions including debounce and throttle mechanisms

## Key Dependencies
- `nui.nvim`: For floating window UI components
- `plenary.nvim`: For HTTP requests via curl functionality
- `OpenAI API`: External service for translation and language detection

## Development Workflow

### Testing Changes
Since this is a Neovim plugin, testing involves:
1. Set OpenAI API key: `export OPENAI_API_KEY="your-key"`
2. Source the plugin in Neovim: `:luafile %` (for current file) or `:luafile lua/translator/init.lua`
3. Test translation: Select text in visual mode and use `<leader>ts` or `:Translate`

### Common Development Commands
- **Reload specific module**: `:lua package.loaded["translator.ui"] = nil; require("translator.ui")`
- **Test streaming**: Toggle `streaming = true/false` in config
- **Debug API calls**: Check `api.lua` for HTTP request logging

### File Structure
- `lua/translator/init.lua`: Main entry, setup, visual selection handling
- `lua/translator/api.lua`: OpenAI API integration with streaming support
- `lua/translator/ui.lua`: NUI-based floating window with real-time updates
- `lua/translator/config.lua`: Configuration management with defaults
- `lua/translator/utils.lua`: Debounce/throttle utilities

## Testing Approach

Manual testing process:
1. **Environment setup**: `export OPENAI_API_KEY="sk-..."`
2. **Neovim testing**:
   - Open test file: `nvim test.txt`
   - Source plugin: `:luafile lua/translator/init.lua`
   - Select text and translate: Visual mode + `<leader>ts`
3. **Streaming verification**: Watch real-time translation updates
4. **Error handling**: Test with invalid API keys, network issues

## Configuration

Key configuration options (set in `setup()` function):
- `translate_engine`: OpenAI API settings for translation
- `detect_engine`: OpenAI API settings for language detection  
- `ui`: Floating window appearance and behavior
- `keymaps`: Custom keybindings for translation

## Architectural Patterns

### Event Handling
- **Debounced translation**: 300ms delay prevents rapid API calls (`utils.debounce()`)
- **Streaming support**: Real-time chunk processing in `api.stream_translate()`
- **UI updates**: Non-blocking buffer updates with cursor positioning

### Module Responsibilities
- **API Layer** (`api.lua`): Handles HTTP requests, streaming, error handling
- **UI Layer** (`ui.lua`): Manages floating windows, content rendering, user interaction
- **Config Layer** (`config.lua`): Centralized configuration with defaults and validation
- **Utils Layer** (`utils.lua`): Shared utilities (debounce, throttle, helpers)

### Performance Features
- **Debounced requests**: 300ms delay prevents excessive API usage
- **Streaming optimization**: Chunk-based processing reduces latency
- **Memory efficiency**: Buffer reuse and proper cleanup

## Common Development Tasks

- Adding new language support: Update `SUPPORTED_LANGUAGES` in config.lua
- Modifying translation prompts: Edit the `prompt` configuration option
- Changing UI layout: Modify ui.lua and the layout configuration
- Adding new API endpoints: Extend api.lua with new functions
- Performance optimization: Use utils.debounce() for frequent operations
- Adding utility functions: Extend utils.lua with new helper functions