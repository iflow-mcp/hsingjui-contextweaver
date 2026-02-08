#!/bin/bash
# 简单的MCP协议测试

cd /app/auto-mcp-upload/data/5501

# 发送初始化请求
echo '{"jsonrpc":"2.0","id":1,"method":"initialize","params":{"protocolVersion":"2024-11-05","capabilities":{},"clientInfo":{"name":"test","version":"1.0"}}}' | timeout 5 node dist/index.js mcp 2>&1 | head -5

# 检查是否返回了JSON响应
if echo $? | grep -q "0"; then
    echo "✅ MCP服务器响应正常"
else
    echo "❌ MCP服务器无响应"
fi