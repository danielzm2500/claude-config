---
description: Playwright E2E testing — automation via the official @playwright/mcp server
allowed-tools: Bash, Read, Write, Glob
---

Run Playwright browser automation for: $ARGUMENTS

**Requires**: `@playwright/mcp` MCP server (configured in `.claude/settings.json`)

---

## Available Actions via Playwright MCP

The Playwright MCP server exposes these capabilities:
- Navigate to URLs (`playwright_navigate`)
- Click elements (`playwright_click`)
- Fill forms (`playwright_fill`)
- Take screenshots (`playwright_screenshot`)
- Get page content (`playwright_get_visible_text`)
- Execute JavaScript (`playwright_evaluate`)
- Wait for elements (`playwright_wait_for_selector`)

---

## Common Use Cases

### Test a Web UI
```
/playwright test the login flow at http://localhost:3000
```

### Screenshot & Audit
```
/playwright screenshot http://localhost:8080 and check for UI issues
```

### Automated E2E Script
```
/playwright write a test that: navigates to X, fills form, submits, verifies success
```

---

## For Flutter Web
If you're running `flutter run -d web`, Playwright can test the Flutter web build:
1. Run `flutter build web` first
2. Serve with `npx serve build/web`
3. Point Playwright at `http://localhost:3000`

---

## For API Testing (via Playwright's fetch)
Playwright MCP can also make HTTP requests — useful for testing REST APIs in your Flutter/Kotlin backends.

---

**Note**: Playwright MCP controls a real browser. Specify exactly what to test, click, or verify and I'll execute it step by step.

For writing persistent test files (`.spec.ts`), tell me and I'll create them in a `/e2e` directory.
