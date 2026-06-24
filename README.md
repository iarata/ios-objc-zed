# idev Zed Extension

This local Zed extension provides Objective-C language metadata, a Tree-sitter
grammar declaration, `clangd` startup arguments, and snippets for iOS 6 UIKit code.
Build, package, and deploy actions are provided by `.zed/tasks.json` and call
`bin/idev`.

## Install as a Dev Extension

Zed currently installs local extensions through the UI:

1. Open the Extensions page.
2. Run `zed: install dev extension`.
3. Select the `editors/zed-idev` folder in this checkout.

The language server command uses `clangd` from `PATH`, falling back to
`/opt/homebrew/opt/llvm/bin/clangd`. Project-specific `compile_commands.json` and
`.clangd` files still define the iOS 6.1 SDK, armv7 target, ARC, and include paths.
