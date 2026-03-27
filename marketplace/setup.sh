#!/bin/bash
# UDS Skill Marketplace Setup
set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
APP_DIR="$SCRIPT_DIR/app"

echo "UDS Skill Marketplace 설치 중..."

# Clone marketplace
if [ ! -d "$APP_DIR" ]; then
  echo "skill-marketplace 저장소를 클론합니다..."
  git clone https://github.com/ghostflare76/skill-marketplace.git "$APP_DIR"
else
  echo "skill-marketplace 저장소가 이미 존재합니다. pull로 업데이트합니다..."
  cd "$APP_DIR" && git pull origin main
fi

cd "$APP_DIR"

# Install dependencies
if command -v bun &> /dev/null; then
  echo "bun으로 의존성을 설치합니다..."
  bun install
else
  echo "npm으로 의존성을 설치합니다..."
  npm install
fi

# Copy pre-configured repos config
if [ -f "$SCRIPT_DIR/repos.config.ts" ]; then
  echo "UDS 플러그인 저장소 설정을 복사합니다..."
  cp "$SCRIPT_DIR/repos.config.ts" src/lib/repos.config.ts
fi

# Copy .env if not exists
if [ ! -f "$APP_DIR/.env" ] && [ -f "$SCRIPT_DIR/.env.example" ]; then
  echo ".env.example을 .env로 복사합니다. 토큰을 설정하세요."
  cp "$SCRIPT_DIR/.env.example" "$APP_DIR/.env"
fi

echo ""
echo "설치 완료!"
echo ""
echo "실행 방법:"
echo "  cd $APP_DIR"
echo "  bun dev   # 또는: npm run dev"
echo ""
echo "브라우저에서 http://localhost:3000 접속"
