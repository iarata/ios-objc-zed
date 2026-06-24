use zed::{LanguageServerId, Worktree};
use zed_extension_api as zed;

struct Ios6ObjectiveC;

impl zed::Extension for Ios6ObjectiveC {
    fn new() -> Self {
        Self
    }

    fn language_server_command(
        &mut self,
        _language_server_id: &LanguageServerId,
        worktree: &Worktree,
    ) -> zed::Result<zed::Command> {
        let command = worktree
            .which("clangd")
            .unwrap_or_else(|| "/opt/homebrew/opt/llvm/bin/clangd".to_string());

        // clangd discovers the nearest compile_commands.json for each opened file.
        // For this workspace that matters because every app under projects/ owns
        // its own generated compile database and .clangd target flags.
        Ok(zed::Command {
            command,
            args: vec![
                "--background-index".to_string(),
                "--completion-style=detailed".to_string(),
                "--header-insertion=iwyu".to_string(),
                "--import-insertions".to_string(),
                "--log=error".to_string(),
            ],
            env: Default::default(),
        })
    }
}

zed::register_extension!(Ios6ObjectiveC);
