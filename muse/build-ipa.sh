#!/usr/bin/env bash
# 用 GitHub Actions 的 macos-15 runner 直接 swiftc 编译 WKWebView 壳，组装未签名 IPA
set -euo pipefail
cd "$(dirname "$0")/.."

APP_NAME="Muse.app"
rm -rf build/muse
mkdir -p "build/muse/Payload/$APP_NAME"
APP="build/muse/Payload/$APP_NAME"

cp muse/Info.plist "$APP/Info.plist"

echo "==> 编译 iOS 壳 (swiftc, arm64-apple-ios15.0)"
xcrun -sdk iphoneos swiftc -O -parse-as-library   -target arm64-apple-ios15.0   muse/AppDelegate.swift muse/WebViewController.swift   -o "$APP/Muse"

echo "==> 打包未签名 IPA"
( cd build/muse && zip -qyr Muse-ios15-unsigned.ipa Payload )
ls -lh build/muse/Muse-ios15-unsigned.ipa
echo "==> 完成: build/muse/Muse-ios15-unsigned.ipa (未签名，请用 Sideloadly/AltStore 自签)"
