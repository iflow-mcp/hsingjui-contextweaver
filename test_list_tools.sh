#!/bin/bash
# 测试list_tools功能

cd /app/auto-mcp-upload/data/5501

# 发送初始化和list_tools请求
(
  echo '{"jsonrpc":"2.0","id":1,"method":"initialize","params":{"protocolVersion":"2024-11-05","capabilities":{},"clientInfo":{"name":"test","version":"1.0"}}}'
  sleep 1
  echo '{"jsonrpc":"2.0","id":2,"method":"notifications/initialized"}'
  sleep 1
  echo '{"jsonrpc":"2.0","id":3,"method":"tools/list"}'
) | timeout 10 node dist/index.js mcp 2>&1 | grep -A 50 '"id":3'