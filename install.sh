#!/usr/bin/env bash

set -eu

SKILL_NAME="research-direction-discovery"
REPOSITORY="0neblaze/research-direction-discovery"
AGENT="universal"
SCOPE="user"
REF="${RDD_REF:-main}"
DESTINATION=""
FROM_LOCAL=""
FORCE=0
DRY_RUN=0

TEMP_ROOT=""
STAGING_DIR=""
BACKUP_DIR=""
BACKUP_ROOT=""
LOCK_DIR=""
LOCK_OWNED=0
LOCK_TOKEN=""
TARGET_DIR=""

usage() {
  cat <<'EOF'
Install Research Direction Discovery as an Agent Skill.

Usage:
  install.sh [options]

Options:
  --agent NAME       universal, claude-code, codex, github-copilot, or opencode
                     (default: universal)
  --scope SCOPE      user or project (default: user)
  --ref REF          Git branch, tag, or commit to download (default: main)
  --dest DIR         Override the parent skills directory
  --from-local DIR   Install from a local skill folder or repository checkout
  --force            Replace an existing install after creating a backup
  --dry-run          Print the resolved source and destination without writing
  -h, --help         Show this help

Examples:
  install.sh
  install.sh --agent claude-code --scope user
  install.sh --agent codex --scope project --ref v0.2.0
  install.sh --from-local . --dest /tmp/agent-skills
EOF
}

die() {
  printf 'ERROR: %s\n' "$*" >&2
  exit 1
}

require_command() {
  command -v "$1" >/dev/null 2>&1 || die "Required command not found: $1. No destination files were changed."
}

cleanup() {
  status=$?

  trap - EXIT HUP INT TERM

  if [ -n "$STAGING_DIR" ] && [ -d "$STAGING_DIR" ]; then
    rm -rf -- "$STAGING_DIR"
  fi

  if [ "$status" -ne 0 ] && [ -n "$BACKUP_DIR" ] && [ -e "$BACKUP_DIR" ] && [ -n "$TARGET_DIR" ] && [ ! -e "$TARGET_DIR" ]; then
    if mv "$BACKUP_DIR" "$TARGET_DIR"; then
      printf 'Restored the previous installation after failure: %s\n' "$TARGET_DIR" >&2
      BACKUP_DIR=""
      if [ -n "$BACKUP_ROOT" ]; then
        rmdir "$BACKUP_ROOT" 2>/dev/null || true
        BACKUP_ROOT=""
      fi
    else
      printf 'ERROR: Automatic rollback failed. Previous installation remains at: %s\n' "$BACKUP_DIR" >&2
    fi
  fi

  if [ -n "$TEMP_ROOT" ] && [ -d "$TEMP_ROOT" ]; then
    rm -rf -- "$TEMP_ROOT"
  fi

  if [ "$status" -ne 0 ] && [ -n "$BACKUP_ROOT" ] && [ -d "$BACKUP_ROOT" ] && [ -z "$(find "$BACKUP_ROOT" -mindepth 1 -print -quit 2>/dev/null)" ]; then
    rmdir "$BACKUP_ROOT" 2>/dev/null || true
  fi

  if [ "$LOCK_OWNED" -eq 1 ] && [ -n "$LOCK_TOKEN" ] && [ -f "$LOCK_TOKEN" ]; then
    rm -f -- "$LOCK_TOKEN"
    rmdir "$LOCK_DIR" 2>/dev/null || printf 'WARNING: Could not remove installer lock: %s\n' "$LOCK_DIR" >&2
  elif [ "$LOCK_OWNED" -eq 1 ]; then
    printf 'WARNING: Installer lock ownership changed; preserving lock: %s\n' "$LOCK_DIR" >&2
  fi

  exit "$status"
}

on_signal() {
  exit "$1"
}

trap cleanup EXIT
trap 'on_signal 129' HUP
trap 'on_signal 130' INT
trap 'on_signal 143' TERM

canonicalize_destination() {
  input=$1

  case "$input" in
    /*) probe=$input ;;
    *) probe="$(pwd)/$input" ;;
  esac

  suffix=""
  while [ ! -d "$probe" ]; do
    if [ -L "$probe" ]; then
      die "Destination path contains a dangling symbolic link: $probe"
    fi
    leaf=$(basename "$probe")
    parent=$(dirname "$probe")
    [ "$parent" != "$probe" ] || die "Could not resolve destination path: $input"
    suffix="/$leaf$suffix"
    probe=$parent
  done

  physical=$(CDPATH= cd -- "$probe" 2>/dev/null && pwd -P) || die "Could not resolve destination path: $input"
  case "$physical" in
    //*) die "Refusing ambiguous double-slash destination path: $input" ;;
  esac
  printf '%s%s\n' "$physical" "$suffix"
}

while [ "$#" -gt 0 ]; do
  case "$1" in
    --agent)
      [ "$#" -ge 2 ] || die "--agent requires a value."
      AGENT=$2
      shift 2
      ;;
    --scope)
      [ "$#" -ge 2 ] || die "--scope requires a value."
      SCOPE=$2
      shift 2
      ;;
    --ref)
      [ "$#" -ge 2 ] || die "--ref requires a value."
      REF=$2
      shift 2
      ;;
    --dest)
      [ "$#" -ge 2 ] || die "--dest requires a value."
      DESTINATION=$2
      shift 2
      ;;
    --from-local)
      [ "$#" -ge 2 ] || die "--from-local requires a value."
      FROM_LOCAL=$2
      shift 2
      ;;
    --force)
      FORCE=1
      shift
      ;;
    --dry-run)
      DRY_RUN=1
      shift
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    --)
      shift
      break
      ;;
    *)
      die "Unknown option: $1. Run with --help for usage."
      ;;
  esac
done

[ "$#" -eq 0 ] || die "Unexpected positional arguments: $*"

case "$AGENT" in
  universal|claude-code|codex|github-copilot|opencode) ;;
  *) die "Unsupported agent: $AGENT" ;;
esac

case "$SCOPE" in
  user|project) ;;
  *) die "Unsupported scope: $SCOPE" ;;
esac

case "$REF" in
  ""|-*|*[!A-Za-z0-9._/-]*) die "Invalid ref: $REF" ;;
esac

if [ -n "$DESTINATION" ]; then
  SKILLS_DIR=$DESTINATION
elif [ "$SCOPE" = "project" ]; then
  case "$AGENT" in
    claude-code) SKILLS_DIR="$(pwd)/.claude/skills" ;;
    *) SKILLS_DIR="$(pwd)/.agents/skills" ;;
  esac
else
  [ -n "${HOME:-}" ] || die "HOME is not set. Use --dest to provide an installation directory."
  case "$AGENT" in
    claude-code) SKILLS_DIR="$HOME/.claude/skills" ;;
    *) SKILLS_DIR="$HOME/.agents/skills" ;;
  esac
fi

SKILLS_DIR=$(canonicalize_destination "$SKILLS_DIR")

case "$SKILLS_DIR" in
  ""|/) die "Refusing unsafe destination directory: ${SKILLS_DIR:-<empty>}" ;;
esac

TARGET_DIR="${SKILLS_DIR%/}/$SKILL_NAME"

if [ -n "$FROM_LOCAL" ]; then
  SOURCE_DESCRIPTION="local:$FROM_LOCAL"
else
  SOURCE_DESCRIPTION="https://github.com/$REPOSITORY@$REF"
fi

if [ "$DRY_RUN" -eq 1 ]; then
  if [ -n "$FROM_LOCAL" ]; then
    if [ -f "$FROM_LOCAL/SKILL.md" ]; then
      DRY_SOURCE_DIR=$FROM_LOCAL
    elif [ -f "$FROM_LOCAL/skills/$SKILL_NAME/SKILL.md" ]; then
      DRY_SOURCE_DIR="$FROM_LOCAL/skills/$SKILL_NAME"
    else
      die "Local source does not contain $SKILL_NAME/SKILL.md: $FROM_LOCAL. No destination files were changed."
    fi
    if find "$DRY_SOURCE_DIR" ! -type f ! -type d -print | grep -q .; then
      die "Source contains symbolic links or special files; refusing installation. No destination files were changed."
    fi
    grep -Eq '^name:[[:space:]]*research-direction-discovery[[:space:]]*$' "$DRY_SOURCE_DIR/SKILL.md" || die "Source SKILL.md has an unexpected name. No destination files were changed."
  else
    require_command curl
    require_command tar
    require_command mktemp
  fi

  writable_probe=$SKILLS_DIR
  while [ ! -e "$writable_probe" ]; do
    parent=$(dirname "$writable_probe")
    [ "$parent" != "$writable_probe" ] || break
    writable_probe=$parent
  done
  [ -d "$writable_probe" ] && [ -w "$writable_probe" ] || die "Destination parent is not writable: $writable_probe. No files were changed."

  printf 'Dry run only; no files were changed.\n'
  printf 'Source: %s\n' "$SOURCE_DESCRIPTION"
  printf 'Agent: %s\n' "$AGENT"
  printf 'Scope: %s\n' "$SCOPE"
  printf 'Destination: %s\n' "$TARGET_DIR"
  printf 'Existing destination: %s\n' "$([ -e "$TARGET_DIR" ] && printf yes || printf no)"
  exit 0
fi

SOURCE_DIR=""

if [ -n "$FROM_LOCAL" ]; then
  if [ -f "$FROM_LOCAL/SKILL.md" ]; then
    SOURCE_DIR=$FROM_LOCAL
  elif [ -f "$FROM_LOCAL/skills/$SKILL_NAME/SKILL.md" ]; then
    SOURCE_DIR="$FROM_LOCAL/skills/$SKILL_NAME"
  else
    die "Local source does not contain $SKILL_NAME/SKILL.md: $FROM_LOCAL. No destination files were changed."
  fi
else
  require_command curl
  require_command tar
  require_command mktemp

  TEMP_ROOT=$(mktemp -d "${TMPDIR:-/tmp}/research-direction-discovery.XXXXXX") || die "Could not create a temporary directory."
  ARCHIVE="$TEMP_ROOT/source.tar.gz"
  EXTRACTED="$TEMP_ROOT/extracted"
  mkdir -p "$EXTRACTED"

  URL="https://codeload.github.com/$REPOSITORY/tar.gz/$REF"
  printf 'Downloading %s\n' "$URL"
  curl -fsSL --retry 3 --retry-delay 1 "$URL" -o "$ARCHIVE" || die "Download failed. No destination files were changed."

  if tar -tzf "$ARCHIVE" | grep -Eq '(^/|(^|/)\.\.(/|$))'; then
    die "Archive contains an unsafe path. No destination files were changed."
  fi

  if ! tar -tvzf "$ARCHIVE" | awk '{ type = substr($1, 1, 1); if (type != "-" && type != "d") exit 1 }'; then
    die "Archive contains a link or special-file entry. No destination files were changed."
  fi

  tar -xzf "$ARCHIVE" -C "$EXTRACTED" || die "Archive extraction failed. No destination files were changed."

  if find "$EXTRACTED" ! -type f ! -type d -print | grep -q .; then
    die "Extracted archive contains a link or special file. No destination files were changed."
  fi

  MATCHES=$(find "$EXTRACTED" -type f -path "*/skills/$SKILL_NAME/SKILL.md" -print)
  MATCH_COUNT=$(printf '%s\n' "$MATCHES" | grep -c . || true)
  [ "$MATCH_COUNT" -eq 1 ] || die "Expected exactly one $SKILL_NAME skill in the archive; found $MATCH_COUNT. No destination files were changed."
  SOURCE_DIR=$(dirname "$MATCHES")
fi

if find "$SOURCE_DIR" ! -type f ! -type d -print | grep -q .; then
  die "Source contains symbolic links; refusing installation. No destination files were changed."
fi

grep -Eq '^name:[[:space:]]*research-direction-discovery[[:space:]]*$' "$SOURCE_DIR/SKILL.md" || die "Source SKILL.md has an unexpected name. No destination files were changed."

SOURCE_DIR=$(CDPATH= cd -- "$SOURCE_DIR" 2>/dev/null && pwd -P) || die "Could not resolve source directory: $SOURCE_DIR"

case "$TARGET_DIR/" in
  "$SOURCE_DIR"/*) die "Destination must not be inside the source skill directory: $TARGET_DIR" ;;
esac

mkdir -p "$SKILLS_DIR" || die "Could not create skills directory: $SKILLS_DIR. No destination files were changed."
[ -d "$SKILLS_DIR" ] && [ -w "$SKILLS_DIR" ] || die "Skills directory is not writable: $SKILLS_DIR. No destination files were changed."

LOCK_DIR="${SKILLS_DIR%/}/.${SKILL_NAME}.install.lock"
if ! mkdir "$LOCK_DIR" 2>/dev/null; then
  die "Another installation is in progress or a stale lock exists: $LOCK_DIR. Confirm no installer is running before removing a stale lock."
fi
LOCK_TOKEN="$LOCK_DIR/owner-$$-$(date -u +%Y%m%dT%H%M%SZ)"
if ! (umask 077 && : > "$LOCK_TOKEN"); then
  rmdir "$LOCK_DIR" 2>/dev/null || true
  LOCK_DIR=""
  LOCK_TOKEN=""
  die "Could not create installer lock ownership marker."
fi
LOCK_OWNED=1

if [ -L "$TARGET_DIR" ]; then
  die "Destination is a symbolic link; refusing to replace it: $TARGET_DIR"
fi

if [ -e "$TARGET_DIR" ] && [ "$FORCE" -ne 1 ]; then
  die "Skill is already installed at $TARGET_DIR. Re-run with --force to replace it. No files were changed."
fi

require_command mktemp
STAGING_DIR=$(mktemp -d "${SKILLS_DIR%/}/.${SKILL_NAME}.install.XXXXXX") || die "Could not create a staging directory in $SKILLS_DIR."
cp -R "$SOURCE_DIR/." "$STAGING_DIR/" || die "Could not copy the skill into the staging directory. No destination files were changed."

grep -Eq '^name:[[:space:]]*research-direction-discovery[[:space:]]*$' "$STAGING_DIR/SKILL.md" || die "Staged SKILL.md failed validation. No destination files were changed."

if [ -e "$TARGET_DIR" ]; then
  BACKUP_ROOT=$(mktemp -d "${TARGET_DIR}.backup-$(date -u +%Y%m%dT%H%M%SZ).XXXXXX") || die "Could not create a secure backup directory."
  BACKUP_DIR="$BACKUP_ROOT/previous"
  mv "$TARGET_DIR" "$BACKUP_DIR" || die "Could not back up the existing installation: $TARGET_DIR"
fi

if [ -e "$TARGET_DIR" ]; then
  if [ -n "$BACKUP_DIR" ]; then
    die "Destination changed during installation; refusing to overwrite it. Previous installation remains at: $BACKUP_DIR"
  fi
  die "Destination appeared during installation; refusing to overwrite it: $TARGET_DIR"
fi

STAGING_NAME=${STAGING_DIR##*/}
if ! mv -n "$STAGING_DIR" "$TARGET_DIR"; then
  die "Could not move the staged skill into place: $TARGET_DIR"
fi

if [ -d "$STAGING_DIR" ]; then
  die "Destination appeared during the final move; refusing to overwrite it: $TARGET_DIR"
fi

if [ -d "$TARGET_DIR/$STAGING_NAME" ]; then
  STAGING_DIR="$TARGET_DIR/$STAGING_NAME"
  die "Destination changed during the final move; installation was not completed: $TARGET_DIR"
fi

STAGING_DIR="$TARGET_DIR"
grep -Eq '^name:[[:space:]]*research-direction-discovery[[:space:]]*$' "$TARGET_DIR/SKILL.md" || die "Installed SKILL.md failed final validation: $TARGET_DIR"
STAGING_DIR=""

printf 'Installed %s\n' "$SKILL_NAME"
printf 'Destination: %s\n' "$TARGET_DIR"
printf 'Source: %s\n' "$SOURCE_DESCRIPTION"
if [ -n "$BACKUP_DIR" ]; then
  printf 'Previous installation backup: %s\n' "$BACKUP_DIR"
fi
