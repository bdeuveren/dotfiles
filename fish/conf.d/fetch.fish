# ====================================================================
# Fetch Tool Integration (fastfetch)
# ====================================================================
# Displays system information on login shells only (not every new shell)
#
# Author: Bert van Deuveren
# Date: 2026-04-20
# ====================================================================

# Only run on login shells to avoid displaying on every terminal/pane
if status is-login
    # macOS: Use fastfetch if available
    if test (uname) = "Darwin"
        if command -v fastfetch &>/dev/null
            fastfetch
        end
    # Linux: Use neofetch if available
    else
        if command -v fastfetch &>/dev/null
            fastfetch
        end
    end
end
