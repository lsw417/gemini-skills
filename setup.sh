#!/bin/bash

# 팀 공용 Gemini 스킬 통합 설치 스크립트
echo "==========================================="
echo "🚀 팀 공용 Gemini 스킬 설치를 시작합니다..."
echo "==========================================="

# 현재 디렉토리 기반 절대 경로 획득
BASE_DIR=$(pwd)

# 1. Team Blueprint Scaffold 설치
echo "📦 [1/3] team-blueprint-scaffold 설치 중..."
gemini skills install "$BASE_DIR/team-blueprint-scaffold" --scope user

# 2. Source-Sync Architect 설치
echo "📦 [2/3] source-sync-architect 설치 중..."
gemini skills install "$BASE_DIR/source-sync-architect" --scope user

# 3. Test Standardization Engine 설치
echo "📦 [3/3] test-standardization-engine 설치 중..."
gemini skills install "$BASE_DIR/test-standardization-engine" --scope user

echo ""
echo "==========================================="
echo "✅ 모든 스킬이 성공적으로 설치/업데이트되었습니다."
echo "💡 적용을 위해 Gemini CLI에서 '/skills reload'를 실행하세요."
echo "==========================================="
echo "※ 참고: 개별 API Key 및 GCP Credential은 프로젝트 초기화 시 개별 설정이 필요합니다."
