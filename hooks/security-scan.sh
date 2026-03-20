#!/usr/bin/env bash
# security-scan.sh — Global PostToolUse hook
# Runs after every Edit/Write to passively flag security issues

# Extract file_path from the tool input JSON
if [ -n "$CLAUDE_TOOL_INPUT" ]; then
  FILE_PATH=$(echo "$CLAUDE_TOOL_INPUT" | python3 -c "import sys,json; d=json.load(sys.stdin); print(d.get('file_path',''))" 2>/dev/null)
fi

# Exit silently if no file or file doesn't exist
[ -z "$FILE_PATH" ] || [ ! -f "$FILE_PATH" ] && exit 0

WARNINGS=()

# Hardcoded passwords
grep -qiE "(password|passwd|pwd)\s*=\s*['\"][^'\"]{3,}" "$FILE_PATH" 2>/dev/null && \
  WARNINGS+=("🔴 HARDCODED PASSWORD — remove and use env vars or Android Keystore")

# Hardcoded API keys
grep -qiE "(api_key|apikey|api[-_]?secret)\s*=\s*['\"][^'\"]{8,}" "$FILE_PATH" 2>/dev/null && \
  WARNINGS+=("🔴 HARDCODED API KEY — use BuildConfig or Flutter --dart-define")

# Hardcoded tokens/secrets
grep -qiE "(secret|token|private_key)\s*=\s*['\"][^'\"]{8,}" "$FILE_PATH" 2>/dev/null && \
  WARNINGS+=("🟠 HARDCODED SECRET/TOKEN — move to secure storage")

# SQL injection via string concatenation
grep -qiE "\"(SELECT|INSERT|UPDATE|DELETE).*\+|rawQuery\s*\(\s*\".*\+" "$FILE_PATH" 2>/dev/null && \
  WARNINGS+=("🔴 SQL INJECTION RISK — use parameterized queries / Room @Query params")

# Insecure HTTP
grep -qE 'http://[^"/(localhost|10\.0\.2\.2|127\.0\.0\.1)]' "$FILE_PATH" 2>/dev/null && \
  WARNINGS+=("🟠 CLEARTEXT HTTP — use https:// and add network_security_config.xml")

# Disabled TLS
grep -qiE "(trustAllCerts|allowAllHostnames|setHostnameVerifier|ALLOW_ALL_HOSTNAME|verify\s*=\s*false)" "$FILE_PATH" 2>/dev/null && \
  WARNINGS+=("🔴 TLS DISABLED — never bypass certificate verification in production")

# Weak hashing
grep -qiE "(MD5|SHA[-_]?1)[^2-9]" "$FILE_PATH" 2>/dev/null && \
  WARNINGS+=("🟠 WEAK HASH — MD5/SHA1 are broken; use SHA-256 or bcrypt for passwords")

# Android world-readable
grep -qiE "MODE_WORLD_READABLE|MODE_WORLD_WRITEABLE" "$FILE_PATH" 2>/dev/null && \
  WARNINGS+=("🔴 ANDROID: World-readable files expose data to other apps")

# Android exported without permission
grep -qiE 'exported\s*=\s*"true"' "$FILE_PATH" 2>/dev/null && \
  WARNINGS+=("🟡 ANDROID: Exported component — ensure android:permission is set")

# Debug logs with sensitive data
grep -qiE "(Log\.[dv]|print(ln)?)\s*\(.*?(password|token|secret|key)" "$FILE_PATH" 2>/dev/null && \
  WARNINGS+=("🟠 SENSITIVE DATA IN LOGS — strip before release")

# debuggable = true
grep -qiE "debuggable\s*=\s*true" "$FILE_PATH" 2>/dev/null && \
  WARNINGS+=("🟡 debuggable=true — ensure this is only in debug build variant")

if [ ${#WARNINGS[@]} -gt 0 ]; then
  echo ""
  echo "🔒 SECURITY SCAN: $(basename "$FILE_PATH")"
  echo "──────────────────────────────────────────"
  for w in "${WARNINGS[@]}"; do
    echo "  $w"
  done
  echo "──────────────────────────────────────────"
  echo "  Run /security-guidance for full analysis."
fi

exit 0