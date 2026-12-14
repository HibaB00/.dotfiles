#!/bin/sh
# Single source of truth for the minimal/mono theme: grey text, bold keywords,
# and four accents (pink types, yellow numbers, green strings, blue functions).
# Edit values here, then run:  make theme   (or  ./scripts/apply-theme.sh )

# --- Backgrounds ----------------------------------------------------------
THEME_BG="#1A1B1F"          # main background
THEME_BG_DARK="#151619"     # darker (sidebar, inactive)
THEME_BG_FLOAT="#1E1F23"    # floats, popups, statusline
THEME_BG_HIGHLIGHT="#363636" # cursorline, subtle selection
THEME_BG_SELECT="#44454A"   # visual selection, marked
THEME_BG_DIFF_ADD="#222A25" # added lines
THEME_BG_DIFF_DELETE="#301F1E" # deleted lines

# --- Foregrounds ----------------------------------------------------------
THEME_FG="#DCDDE0"          # default text
THEME_FG_BRIGHT="#F0F1F3"   # keywords (bold), emphasis
THEME_FG_DARK="#ACADB1"     # secondary text, operators, punctuation
THEME_COMMENT="#6C6E77"     # comments, inactive borders
THEME_GUTTER="#5A5C64"      # line numbers, hints

# --- Accents ------------------------------------------------------------------
THEME_BLUE="#A6C0E0"        # functions, info, git changes
THEME_CYAN="#8CCED6"        # links, active borders
THEME_TEAL="#8CD0BE"        # hints
THEME_MAGENTA="#E1A2C2"     # types, tags (the pink)
THEME_PURPLE="#BCABE8"      # rare accents
THEME_STRING="#A9D9AE"      # strings
THEME_VARIABLE="#DCDDE0"    # variables, parameters (same as text)
THEME_NUMBER="#EAD68A"      # numbers, booleans, constants
THEME_RED="#EC8486"         # errors, deletions

# --- Semantic (non-syntax) --------------------------------------------------
THEME_GREEN="#A9D9AE"       # success, additions
THEME_YELLOW="#EAD68A"      # warnings
THEME_ORANGE="#EBB589"      # rare accents

# Export so child processes (envsubst, etc.) can see them.
export THEME_BG THEME_BG_DARK THEME_BG_FLOAT THEME_BG_HIGHLIGHT THEME_BG_SELECT
export THEME_BG_DIFF_ADD THEME_BG_DIFF_DELETE
export THEME_FG THEME_FG_BRIGHT THEME_FG_DARK THEME_COMMENT THEME_GUTTER
export THEME_BLUE THEME_CYAN THEME_TEAL THEME_MAGENTA THEME_PURPLE
export THEME_STRING THEME_VARIABLE THEME_NUMBER THEME_RED
export THEME_GREEN THEME_YELLOW THEME_ORANGE
