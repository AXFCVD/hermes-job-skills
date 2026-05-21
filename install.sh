#!/bin/bash
# Hermes Job Skills 安装脚本
set -e

SKILLS_DIR="/home/ubuntu/.hermes/skills"
CONFIG_DIR="/home/ubuntu/.hermes/skills/config"

echo "Installing Hermes Job Skills..."
echo ""

# 复制技能文件
cp -r skills/* "/"
echo "[OK] Skills copied to "

# 复制配置文件（不覆盖已有）
if [ ! -f "/profile.yml" ]; then
    mkdir -p ""
    cp config/profile.yml "/"
    echo "[OK] Config copied to "
else
    echo "[SKIP] profile.yml already exists"
fi

if [ ! -f "/thresholds.yml" ]; then
    cp config/thresholds.yml "/"
    echo "[OK] thresholds.yml copied"
else
    echo "[SKIP] thresholds.yml already exists"
fi

echo ""
echo "Installation complete!"
echo "Next: edit /profile.yml with your info"
echo "Then: hermes -s job-search '帮我找岗位'"
