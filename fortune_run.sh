#!/bin/bash
# 每日运势 · 一键编译并启动
# 用法：把本脚本和 DailyFortune.swift 放同一目录，然后 ./fortune_run.sh

cd "$(dirname "$0")" || exit 1

echo "🔮 编译中..."
swiftc DailyFortune.swift -o DailyFortune -parse-as-library \
  -framework SwiftUI -framework AppKit || { echo "❌ 编译失败"; exit 1; }

echo "📦 打包 .app ..."
mkdir -p DailyFortune.app/Contents/MacOS
cp DailyFortune DailyFortune.app/Contents/MacOS/DailyFortune

cat > DailyFortune.app/Contents/Info.plist <<'PLIST'
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
  <key>CFBundleName</key><string>DailyFortune</string>
  <key>CFBundleExecutable</key><string>DailyFortune</string>
  <key>CFBundleIdentifier</key><string>com.you.dailyfortune</string>
  <key>CFBundlePackageType</key><string>APPL</string>
  <key>LSUIElement</key><true/>
</dict>
</plist>
PLIST

pkill -f DailyFortune.app/Contents/MacOS/DailyFortune 2>/dev/null

echo "🎴 启动！点右上角菜单栏的 🔮 查看今日运势"
open DailyFortune.app
