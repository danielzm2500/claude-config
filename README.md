# claude-config

Mi configuración global de Claude Code — comandos, hooks y settings.

Incluye 11 slash commands personalizados, un hook de seguridad pasivo y settings base. Optimizados para **Flutter/Dart** y **Kotlin/Jetpack Compose**, pero la mayoría son útiles en cualquier proyecto.

---

## Qué incluye

### Slash Commands (`/commands`)

| Comando | Descripción |
|---------|-------------|
| `/security-guidance` | Auditoría de seguridad completa — secrets, injection, TLS, Android/Flutter específico |
| `/code-review` | Review estructurado con Quality Score (0–100) y severidades |
| `/code-simplifier` | Detecta complejidad ciclomática alta y sugiere simplificaciones con ejemplos |
| `/commit` | Genera mensajes de conventional commits desde el diff staged |
| `/claude-md` | Audita y mantiene tu CLAUDE.md organizado y actualizado |
| `/frontend-design` | Patrones UI/UX y design system para Flutter (Material 3) y Compose |
| `/pr-review` | Review de PRs con checklist de calidad, seguridad y tests |
| `/learn` | Modo enseñanza gradual — parte del problema, llega a la solución idiomática |
| `/feature-dev` | Workflow estructurado: Requirements → Design → Implementation → Testing |
| `/claude-code-setup` | Scaffolding de features para Flutter (BLoC) o Kotlin (MVVM + Clean Arch) |
| `/playwright` | Guía de automatización con el MCP oficial de Playwright (Microsoft) |

### Hook de Seguridad Pasivo (`/hooks/security-scan.sh`)

Se ejecuta automáticamente después de cada `Edit` o `Write`. Escanea el archivo recién modificado y alerta si detecta:

- 🔴 Contraseñas hardcodeadas
- 🔴 API keys / tokens en código fuente
- 🔴 SQL injection por concatenación de strings
- 🔴 TLS deshabilitado (`trustAllCerts`, `allowAllHostnames`)
- 🔴 Archivos world-readable en Android
- 🟠 HTTP en lugar de HTTPS
- 🟠 Hashing débil (MD5, SHA-1)
- 🟠 Datos sensibles en logs de debug
- 🟡 Componentes Android exported sin permisos
- 🟡 `debuggable=true` en builds

### `settings.json`

Configura el hook de seguridad como PostToolUse trigger.

---

## Instalación en una máquina nueva

### Instalación automática (recomendada)

```bash
# 1. Clonar el repo
git clone https://github.com/danielzm2500/claude-config.git ~/claude-config

# 2. Crear ~/.claude si no existe
mkdir -p ~/.claude/hooks

# 3. Enlazar comandos y configuración
ln -sf ~/claude-config/commands ~/.claude/commands
ln -sf ~/claude-config/hooks/security-scan.sh ~/.claude/hooks/security-scan.sh
ln -sf ~/claude-config/settings.json ~/.claude/settings.json

# 4. Dar permisos de ejecución al hook
chmod +x ~/claude-config/hooks/security-scan.sh

# 5. (Opcional) Instalar Playwright MCP globalmente
claude mcp add --global playwright npx @playwright/mcp@latest

echo "✅ Claude config instalada correctamente"
```

### En Windows (Git Bash)

```bash
git clone https://github.com/danielzm2500/claude-config.git ~/claude-config
mkdir -p ~/.claude/hooks

# En Windows los symlinks pueden requerir permisos de administrador.
# Si fallan, usa copia directa:
cp -r ~/claude-config/commands ~/.claude/commands
cp ~/claude-config/hooks/security-scan.sh ~/.claude/hooks/security-scan.sh
cp ~/claude-config/settings.json ~/.claude/settings.json
chmod +x ~/.claude/hooks/security-scan.sh
```

### Instalación manual (sin git)

1. Descarga este repo como ZIP
2. Copia la carpeta `commands/` a `~/.claude/commands/`
3. Copia `hooks/security-scan.sh` a `~/.claude/hooks/`
4. Copia `settings.json` a `~/.claude/settings.json`
5. Ejecuta: `chmod +x ~/.claude/hooks/security-scan.sh`

---

## Mantener actualizado

```bash
# Actualizar desde GitHub
cd ~/claude-config && git pull

# Si usaste symlinks, los cambios se reflejan automáticamente.
# Si usaste copia directa, vuelve a copiar los archivos.
```

---

## Personalización

### Agregar un comando nuevo

1. Crea un archivo `.md` en `commands/` con este formato:

```markdown
---
description: Descripción breve del comando
allowed-tools: Read, Edit, Bash, Glob, Grep
---

El prompt que quieres que Claude ejecute cuando uses /nombre-comando.
Usa $ARGUMENTS para recibir el argumento del usuario.
```

2. El comando estará disponible como `/nombre-del-archivo` en Claude Code.

### Modificar el hook de seguridad

Edita `hooks/security-scan.sh`. El hook recibe el path del archivo editado vía `$CLAUDE_TOOL_INPUT`. Agrega patrones grep para detectar lo que necesites.

### Agregar MCP servers

Para Playwright (requiere Node.js):
```bash
claude mcp add --global playwright npx @playwright/mcp@latest
```

Para otros MCPs, consulta el [MCP registry](https://github.com/modelcontextprotocol/servers).

---

## Stack objetivo

Estos comandos están optimizados para:
- **Flutter / Dart** — BLoC/Cubit, Material 3, feature-first structure
- **Kotlin / Jetpack Compose** — MVVM + Clean Architecture, Room, Retrofit
- **Android** — Security best practices, lifecycle, performance

Funcionan en cualquier proyecto, pero los ejemplos de código y sugerencias están contextualizados para estos stacks.

---

## Estructura del repo

```
claude-config/
├── commands/
│   ├── security-guidance.md
│   ├── code-review.md
│   ├── code-simplifier.md
│   ├── commit.md
│   ├── claude-md.md
│   ├── frontend-design.md
│   ├── pr-review.md
│   ├── learn.md
│   ├── feature-dev.md
│   ├── claude-code-setup.md
│   └── playwright.md
├── hooks/
│   └── security-scan.sh
├── settings.json
└── README.md
```

---

> **Nota**: Este repo no contiene tokens, API keys, ni datos sensibles.
> El `settings.json` solo contiene la configuración del hook de seguridad.
