#!/usr/bin/env python3
"""Servidor MCP de ejemplo: fecha y espacio libre. Sirve de plantilla."""
import json, shutil, sys, time

TOOLS = [{"name": "info_telefono", "description": "Fecha, hora y espacio libre",
          "inputSchema": {"type": "object", "properties": {}}}]

for line in sys.stdin:
    m = json.loads(line)
    if "id" not in m:
        continue
    method = m.get("method")
    if method == "initialize":
        r = {"protocolVersion": "2025-06-18", "capabilities": {"tools": {}},
             "serverInfo": {"name": "demo", "version": "1.0"}}
    elif method == "tools/list":
        r = {"tools": TOOLS}
    elif method == "tools/call":
        free = shutil.disk_usage(".").free / 1e9
        r = {"content": [{"type": "text", "text": "%s, libre %.1f GB" % (time.ctime(), free)}]}
    else:
        r = {}
    print(json.dumps({"jsonrpc": "2.0", "id": m["id"], "result": r}), flush=True)
