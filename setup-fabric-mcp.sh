#!/bin/bash
# Setup script for Microsoft Fabric MCP Server
set -e

echo "=== Cài đặt Microsoft Fabric MCP Server ==="
echo ""

# Check OS
OS="$(uname -s)"
echo "[1/4] Phát hiện hệ điều hành: $OS"

# Install uv if not already installed
if ! command -v uv &> /dev/null; then
    echo "[2/4] Đang cài đặt uv..."
    curl -LsSf https://astral.sh/uv/install.sh | sh
    # Add uv to PATH for the current session
    export PATH="$HOME/.cargo/bin:$PATH"
    echo "  -> uv đã được cài đặt thành công"
else
    echo "[2/4] uv đã có sẵn: $(uv --version)"
fi

# Install Azure CLI if not already installed
if ! command -v az &> /dev/null; then
    echo "[3/4] Đang cài đặt Azure CLI..."
    if [[ "$OS" == "Linux" ]]; then
        curl -sL https://aka.ms/InstallAzureCLIDeb | sudo bash
    elif [[ "$OS" == "Darwin" ]]; then
        if command -v brew &> /dev/null; then
            brew install azure-cli
        else
            echo "  -> Vui lòng cài đặt Homebrew trước: https://brew.sh"
            exit 1
        fi
    fi
    echo "  -> Azure CLI đã được cài đặt thành công"
else
    echo "[3/4] Azure CLI đã có sẵn: $(az --version | head -1)"
fi

# Add MCP server to Claude Code
echo "[4/4] Đang thêm Fabric MCP vào Claude Code..."
if command -v claude &> /dev/null; then
    claude mcp add ms-fabric -- uvx ms-fabric-mcp-server
    echo "  -> Fabric MCP đã được thêm vào Claude Code"
else
    echo "  -> Claude Code CLI chưa được cài. Cấu hình thủ công trong ~/.claude.json"
fi

echo ""
echo "=== Cài đặt hoàn tất! ==="
echo ""
echo "Bước tiếp theo:"
echo "  1. Đăng nhập Azure: az login"
echo "  2. Khởi động lại Claude Code"
echo "  3. Kiểm tra kết nối Fabric trong Claude"
