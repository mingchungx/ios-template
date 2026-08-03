#!/usr/bin/env bash
#
# setup.sh — turn this template into your app.
#
# Asks for the app's name and identity, rewrites every placeholder across the
# iOS project and the marketing site, renames the directories and the Swift
# files that carry the template's name, installs the app README over the
# template one, and deletes itself.
#
# Run it once, from the repo root:  ./setup.sh
#
set -euo pipefail

# ── Placeholders this template ships with ────────────────────────────────────
# Order matters: the specific strings are replaced before the generic ones they
# contain, so `https://ios-template.vercel.app` is not half-rewritten by the
# `ios-template` → slug pass.
readonly PH_NAME="iOS Template"          # display name
readonly PH_SLUG="ios-template"          # directory + Tuist target name
readonly PH_PREFIX="IosTemplate"         # Swift type / module name
readonly PH_BUNDLE="com.example.iostemplate"
readonly PH_URL="https://ios-template.vercel.app"
readonly PH_REPO="https://github.com/your-org/ios-template"
readonly PH_EMAIL="support@example.com"
readonly PH_COMPANY="Example"
readonly PH_LEGAL_NAME="Example Inc."
readonly PH_COMPANY_URL="https://example.com"

readonly ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$ROOT"

# ── Output helpers ───────────────────────────────────────────────────────────
if [ -t 1 ]; then
    readonly B=$'\033[1m' DIM=$'\033[2m' RED=$'\033[31m' GRN=$'\033[32m' RST=$'\033[0m'
else
    readonly B='' DIM='' RED='' GRN='' RST=''
fi

info() { printf '%s\n' "$*"; }
step() { printf '%s→%s %s\n' "$DIM" "$RST" "$*"; }
warn() { printf '%s!%s %s\n' "$RED" "$RST" "$*" >&2; }
die() { warn "$*"; exit 1; }

# ── Guards ───────────────────────────────────────────────────────────────────
[ -d "$ROOT/$PH_SLUG" ] && [ -f "$ROOT/.template/README.app.md" ] ||
    die "This does not look like an unconfigured template (no $PH_SLUG/ or .template/). setup.sh runs once."

command -v perl >/dev/null 2>&1 || die "perl is required (it ships with macOS)."

# ── Derivations ──────────────────────────────────────────────────────────────
slugify() {
    printf '%s' "$1" |
        tr '[:upper:]' '[:lower:]' |
        sed -E 's/[^a-z0-9]+/-/g; s/^-+//; s/-+$//'
}

# `my-app` → `MyApp`. This is also how Tuist derives the Swift module name from
# a target name, which is why the test file's `@testable import` uses it.
pascalize() {
    printf '%s' "$1" | awk -F- '{ for (i = 1; i <= NF; i++) printf toupper(substr($i, 1, 1)) substr($i, 2) }'
}

# ── Prompting ────────────────────────────────────────────────────────────────
# ask <varname> <prompt> <default> [validation-regex] [hint]
ask() {
    local var="$1" prompt="$2" default="${3:-}" pattern="${4:-}" hint="${5:-}" reply
    while true; do
        if [ -n "$default" ]; then
            printf '%s%s%s %s[%s]%s: ' "$B" "$prompt" "$RST" "$DIM" "$default" "$RST"
        else
            printf '%s%s%s: ' "$B" "$prompt" "$RST"
        fi
        IFS= read -r reply || die "aborted."
        reply="${reply:-$default}"
        if [ -z "$reply" ]; then
            warn "Required."
            continue
        fi
        if [ -n "$pattern" ] && ! printf '%s' "$reply" | grep -qE "$pattern"; then
            warn "${hint:-Invalid value.}"
            continue
        fi
        printf -v "$var" '%s' "$reply"
        return 0
    done
}

confirm() {
    local reply
    printf '%s%s%s [y/N]: ' "$B" "$1" "$RST"
    IFS= read -r reply || return 1
    [[ "$reply" =~ ^[Yy] ]]
}

# ── Interview ────────────────────────────────────────────────────────────────
cat <<EOF

${B}iOS app template setup${RST}
${DIM}Every answer can be changed later — nothing here is load-bearing except the
slug, which names the directory and the Tuist target.${RST}

EOF

ask APP_NAME "App name" "" '.' "Give the app a name."

DEFAULT_SLUG="$(slugify "$APP_NAME")"
ask APP_SLUG "Project slug (directory and Tuist target)" "$DEFAULT_SLUG" \
    '^[a-z0-9]+(-[a-z0-9]+)*$' "Lowercase letters, digits, and single hyphens."

MODULE="$(pascalize "$APP_SLUG")"
ask APP_PREFIX "Swift type prefix" "$MODULE" \
    '^[A-Za-z][A-Za-z0-9]*$' "Letters and digits, starting with a letter."

DEFAULT_BUNDLE="com.example.$(printf '%s' "$APP_SLUG" | tr -d '-')"
ask APP_BUNDLE "Bundle identifier" "$DEFAULT_BUNDLE" \
    '^[A-Za-z0-9][A-Za-z0-9-]*(\.[A-Za-z0-9][A-Za-z0-9-]*)+$' "Reverse-DNS, e.g. com.yourcompany.appname."

ask SITE_URL "Website URL" "https://${APP_SLUG}.vercel.app" \
    '^https?://[^ ]+$' "A full URL, starting with https://."

ask SITE_EMAIL "Support email (appears in the Privacy Policy)" "" \
    '^[^@ ]+@[^@ ]+\.[^@ ]+$' "A real address — users and Apple both use it."

ask COMPANY "Company or developer name" "" '.' "Required."
ask LEGAL_NAME "Legal entity name (named in the Terms)" "$COMPANY" '.' "Required."
ask COMPANY_URL "Company URL" "$SITE_URL" '^https?://[^ ]+$' "A full URL."

printf '%sGitHub repository URL%s %s[none]%s: ' "$B" "$RST" "$DIM" "$RST"
IFS= read -r REPO_URL || REPO_URL=""

# ── Summary ──────────────────────────────────────────────────────────────────
cat <<EOF

${B}About to configure:${RST}

  App name          ${APP_NAME}
  Slug / target     ${APP_SLUG}
  Swift prefix      ${APP_PREFIX}   ${DIM}(module: ${MODULE})${RST}
  Bundle id         ${APP_BUNDLE}
  Website           ${SITE_URL}
  Support email     ${SITE_EMAIL}
  Company           ${COMPANY}  ${DIM}(${LEGAL_NAME}, ${COMPANY_URL})${RST}
  Repository        ${REPO_URL:-none}

${DIM}This rewrites files in place across ${ROOT}.${RST}

EOF

confirm "Proceed?" || die "Nothing changed."
printf '\n'

# ── Substitution ─────────────────────────────────────────────────────────────
# Whitelist by extension: everything the template ships that is text, and
# nothing that is a lockfile, an image, or generated.
collect_files() {
    find . \
        \( -name .git -o -name node_modules -o -name .next -o -name out \
           -o -name Derived -o -name .build -o -name '*.xcodeproj' \
           -o -name '*.xcworkspace' \) -prune -o \
        -type f \
        \( -name '*.swift' -o -name '*.md' -o -name '*.json' -o -name '*.ts' \
           -o -name '*.tsx' -o -name '*.css' -o -name '*.mjs' -o -name '*.js' \
           -o -name '*.html' -o -name '*.storyboard' -o -name '*.xcprivacy' \
           -o -name '*.plist' -o -name '*.yml' -o -name '.gitignore' \) \
        ! -name 'pnpm-lock.yaml' ! -name 'setup.sh' \
        -print
}

FILES=()
while IFS= read -r f; do FILES+=("$f"); done < <(collect_files)
[ "${#FILES[@]}" -gt 0 ] || die "Found no files to rewrite."

# \Q…\E quotes the needle so dots and slashes in URLs are literal; the
# replacement comes from the environment so it needs no escaping either.
subst() {
    if [ "$1" = "$2" ]; then return 0; fi
    SUBST_FROM="$1" SUBST_TO="$2" perl -pi -e \
        's/\Q$ENV{SUBST_FROM}\E/$ENV{SUBST_TO}/g' "${FILES[@]}"
}

step "Rewriting placeholders in ${#FILES[@]} files"

# The module name first: it is a prefix of nothing else, but it must win over
# the generic prefix pass when the two differ.
subst "@testable import $PH_PREFIX" "@testable import $MODULE"

# Specific before generic.
subst "$PH_URL" "$SITE_URL"
subst "$PH_REPO" "${REPO_URL:-$PH_REPO}"
subst "$PH_EMAIL" "$SITE_EMAIL"
subst "$PH_LEGAL_NAME" "$LEGAL_NAME"
subst "$PH_COMPANY_URL" "$COMPANY_URL"
subst "$PH_BUNDLE" "$APP_BUNDLE"
subst "$PH_NAME" "$APP_NAME"
subst "$PH_PREFIX" "$APP_PREFIX"
subst "$PH_SLUG" "$APP_SLUG"
# Last: the bare company name, which is a substring of the legal name above.
subst "$PH_COMPANY" "$COMPANY"

# No repository means no footer link; site.ts types the field as nullable so the
# footer already handles it.
if [ -z "$REPO_URL" ]; then
    perl -pi -e 's{^(\s*)repository: ".*" as string \| null,$}{$1repository: null,}' \
        web/src/lib/site.ts
fi

# ── Renames ──────────────────────────────────────────────────────────────────
step "Renaming project files and directories"

mv "$PH_SLUG/$PH_SLUG/Sources/${PH_PREFIX}App.swift" \
   "$PH_SLUG/$PH_SLUG/Sources/${APP_PREFIX}App.swift"
mv "$PH_SLUG/$PH_SLUG/Tests/${PH_PREFIX}Tests.swift" \
   "$PH_SLUG/$PH_SLUG/Tests/${APP_PREFIX}Tests.swift"

if [ "$APP_SLUG" != "$PH_SLUG" ]; then
    mv "$PH_SLUG/$PH_SLUG" "$PH_SLUG/$APP_SLUG"
    mv "$PH_SLUG" "$APP_SLUG"
fi

# ── Template teardown ────────────────────────────────────────────────────────
step "Installing the app README"
mv .template/README.app.md README.md
rm -rf .template

mkdir -p tasks/archive

# Self-delete now rather than after the git commit, so setup.sh never lands in
# the new repo's history. Unlinking a running script is safe — bash keeps
# reading from its already-open file descriptor.
rm -f "$ROOT/setup.sh"

# ── Git ──────────────────────────────────────────────────────────────────────
printf '\n'
if [ -d .git ]; then
    if confirm "Reset git history and start fresh?"; then
        rm -rf .git
        git init -q
        git add -A
        git commit -qm "Initial commit from ios-template"
        step "New git history created"
    fi
else
    if confirm "Initialize a git repository?"; then
        git init -q
        git add -A
        git commit -qm "Initial commit from ios-template"
        step "Git repository initialized"
    fi
fi

# ── Rename the repo folder itself ────────────────────────────────────────────
FINAL_PATH="$ROOT"
if [ "$(basename "$ROOT")" != "$APP_SLUG" ]; then
    printf '\n'
    if confirm "Rename this folder to '$APP_SLUG'?"; then
        TARGET="$(dirname "$ROOT")/$APP_SLUG"
        if [ -e "$TARGET" ]; then
            warn "$TARGET already exists — leaving the folder name alone."
        else
            # Done last: everything above has already been written, and moving a
            # directory does not disturb a shell whose cwd is inside it.
            mv "$ROOT" "$TARGET"
            FINAL_PATH="$TARGET"
            step "Moved to $TARGET"
        fi
    fi
fi

case "$APP_BUNDLE" in
    com.example.*)
        printf '\n'
        warn "Bundle id is still com.example.* — set a real one in $APP_SLUG/Project.swift before you build for the App Store."
        ;;
esac

cat <<EOF

${GRN}${B}Done.${RST} ${APP_NAME} is set up at ${FINAL_PATH}

${B}Next:${RST}
  1. cd "${FINAL_PATH}/${APP_SLUG}" && tuist install && tuist generate
  2. Check the deployment target and destinations in ${APP_SLUG}/Project.swift
     (ships as iOS 26, iPhone-only).
  3. Add the app icon — a 1024×1024 PNG, no alpha — to
     ${APP_SLUG}/${APP_SLUG}/Resources/Assets.xcassets/AppIcon.appiconset/
     and list the filename in its Contents.json.
  4. Rewrite design/design.md. Agents follow it; the TODO sections are yours.
  5. ${B}Read web/src/app/privacy/page.tsx and terms/page.tsx.${RST} They claim the
     app collects nothing and makes no network requests. Keep that true, or
     change them — and set site.legal for your jurisdiction.
  6. cd web && pnpm install && pnpm dev

EOF
