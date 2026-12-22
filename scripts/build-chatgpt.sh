#!/usr/bin/env bash
# Builds dist/searchspot-chatgpt.zip, the package uploaded in ChatGPT's Plugins dashboard:
# plugin.json and mcp.json at the root, the logo, and the skills shared with the Claude plugin
# (claude/skills is the single source).
set -euo pipefail

root="$(cd "$(dirname "$0")/.." && pwd)"
out="$root/dist"
stage="$(mktemp -d)"
trap 'rm -rf "$stage"' EXIT

python3 - "$root/chatgpt/plugin.json" "$root/chatgpt/mcp.json" <<'EOF'
import json, sys
plugin = json.load(open(sys.argv[1]))
mcp = json.load(open(sys.argv[2]))
ui = plugin["extensions"]["com.openai"]["interface"]
prompts = ui.get("defaultPrompt", [])
assert len(prompts) <= 3, "at most 3 default prompts"
assert all(len(p) <= 128 for p in prompts), "default prompts are at most 128 characters"
for key in ("displayName", "shortDescription", "longDescription", "developerName",
            "privacyPolicyURL", "termsOfServiceURL", "supportURL", "websiteURL", "logo"):
    assert ui.get(key), f"interface.{key} is required"
for key, limit in (("displayName", 30), ("shortDescription", 30), ("longDescription", 4000)):
    assert len(ui[key]) <= limit, f"interface.{key} is at most {limit} characters"
for name, server in mcp["mcpServers"].items():
    assert server["url"].startswith("https://"), f"{name}: url must be https"
    auth = server.get("extensions", {}).get("com.openai", {}).get("auth", {})
    assert auth.get("type") == "oauth", f"{name}: extensions.com.openai.auth.type must be oauth"
    for key in ("authorizationUrl", "tokenUrl"):
        assert auth.get(key, "").startswith("https://"), f"{name}: auth.{key} must be https"
    assert auth.get("client", {}).get("mode"), f"{name}: auth.client.mode is required"
EOF

cp "$root/chatgpt/plugin.json" "$root/chatgpt/mcp.json" "$stage/"
cp -R "$root/chatgpt/assets" "$stage/assets"
cp -R "$root/claude/skills" "$stage/skills"
find "$stage" \( -name '.DS_Store' -o -name '*.app.json' \) -delete

mkdir -p "$out"
rm -f "$out/searchspot-chatgpt.zip"
(cd "$stage" && zip -qr -X "$out/searchspot-chatgpt.zip" .)
unzip -l "$out/searchspot-chatgpt.zip"
