
# Created by `pipx` on 2024-09-28 12:32:46
export PATH="$PATH:/Users/christian/.local/bin"

# pnpm
export PNPM_HOME="/Users/christian/Library/pnpm"
case ":$PATH:" in
  *":$PNPM_HOME:"*) ;;
  *) export PATH="$PNPM_HOME:$PATH" ;;
esac
# pnpm end
