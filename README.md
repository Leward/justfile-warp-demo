# Just Autocompletion Issue in Warp

## Issue Description

Bash autocompletion for the `just` command runner does not work properly in Warp terminal.

## Environment

- **Terminal**: Warp
- **Shell**: Bash 5.3.0(1)-release
- **OS**: Fedora Linux
- **Just Version**: (run `just --version` to check)

## Setup Instructions

To set up bash completion for `just`:

1. Generate the completion script:
   ```bash
   just --completions bash > ~/.bashrc.d/just-completion.sh
   ```
   
   (Create `~/.bashrc.d/` directory first if it doesn't exist: `mkdir -p ~/.bashrc.d`)

2. Source it in your current shell to test:
   ```bash
   source ~/.bashrc.d/just-completion.sh
   ```

3. For persistent setup, ensure your `~/.bashrc` loads files from `~/.bashrc.d/`:
   ```bash
   if [ -d ~/.bashrc.d ]; then
       for rc in ~/.bashrc.d/*; do
           if [ -f "$rc" ]; then
               . "$rc"
           fi
       done
   fi
   ```

## Expected Behavior

When typing `just <TAB>` in the terminal, it should show available recipes:
- build
- test
- lint
- format
- clean
- dev
- deploy
- migrate
- seed
- docs
- health-check

Additionally, when typing `just --<TAB>`, it should show available flags and options.

## Actual Behavior

Autocompletion does not trigger or does not show the expected suggestions in Warp.

## Testing

To test autocompletion in this demo:

1. Navigate to this directory:
   ```bash
   cd ~/dev/justfile-demo
   ```

2. Verify the justfile is recognized:
   ```bash
   just --list
   ```

3. Test autocompletion:
   - Type `just ` and press TAB (should show recipe names)
   - Type `just b` and press TAB (should complete to `build`)
   - Type `just --` and press TAB (should show flags)

## Comparison with Other Terminals

The same completion setup works correctly in:
- Konsole (KDE)

## Additional Notes

- The completion function `_just()` is properly defined and registered
- Running `type _just` confirms the function exists
- Running `complete -p just` shows the completion is registered
- The issue appears to be specific to Warp's handling of bash completions
