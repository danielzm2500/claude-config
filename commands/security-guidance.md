---
description: Full security audit — hardcoded secrets, auth bypass, injection risks (Flutter + Kotlin)
allowed-tools: Read, Grep, Glob, Bash
---

Perform a comprehensive security audit on: $ARGUMENTS
(If no argument, audit all recently modified files via `git diff --name-only HEAD~5`)

Stack: Flutter/Dart (HandyMan) and Kotlin/Jetpack Compose (Tianguis Simulator).

Scan for every category below and explain **why each is a risk**, not just that it is one:

### 1. Hardcoded Secrets
- Passwords, API keys, tokens, private keys in source code
- Secrets in pubspec.yaml, build.gradle, AndroidManifest.xml
- **Why it matters**: version control history is permanent — even deleted secrets can be recovered

### 2. Injection Risks
- SQL injection: string concatenation in queries instead of parameterized queries
- Shell injection: user input passed to exec/Process
- Intent injection (Android): implicit intents that process external data

### 3. Authentication & Authorization
- Missing auth checks before sensitive operations
- Insecure direct object references (accessing resources by ID without ownership check)
- Improper session/token management

### 4. Insecure Data Storage
- Cleartext sensitive data in SharedPreferences
- World-readable files (MODE_WORLD_READABLE)
- Unencrypted local SQLite with sensitive data
- Flutter: sensitive data in plain SharedPreferences vs flutter_secure_storage

### 5. Network Security
- Cleartext HTTP traffic
- Disabled TLS verification (trustAllCerts, allowAllHostnames)
- Missing certificate pinning for sensitive endpoints
- Android: missing network_security_config.xml

### 6. Android-Specific
- Exported components (Activities, Services, Receivers) without permissions
- Implicit intents handling sensitive operations
- android:debuggable=true in release builds
- android:allowBackup=true exposing user data
- Tapjacking protection missing on sensitive screens

### 7. Flutter-Specific
- Secrets via --dart-define exposed in compiled binary
- Missing flutter_secure_storage for tokens (using SharedPreferences instead)
- Sensitive data rendered in widget tree (visible in screenshots/recents)

### 8. Cryptography
- MD5 or SHA-1 for password hashing (use bcrypt/Argon2)
- ECB cipher mode
- Static or predictable IVs
- Hardcoded encryption keys

---

For **each finding** output:
- Severity: 🔴 CRITICAL / 🟠 HIGH / 🟡 MEDIUM / 🔵 LOW
- File and line number
- The vulnerable code snippet
- **Why** it's dangerous (concrete attack scenario)
- Fixed version with explanation of the defense

End with:
## Security Score: XX/100
## Top 3 Remediation Priorities (in order of risk)