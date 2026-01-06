# LSP Usage

Prefer using LSP (Language Server Protocol) tools for code navigation and analysis when available:
- Use LSP for finding definitions, references, and symbols instead of grepping
- LSP provides type information, hover documentation, and accurate code structure
- Fall back to grep/ripgrep only when LSP is unavailable or for simple text searches across non-code files

Example: Use find references to find all usages of a function instead of `grep -r "functionName"`.
