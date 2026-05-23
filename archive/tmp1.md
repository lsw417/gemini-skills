# Export: 00_root

이 파일은 프로젝트 복원을 위한 백업 파일입니다. 아래의 파일 경로와 내용을 참고하여 동일하게 구성할 수 있습니다.

### `README.md`

`````md
# 팀 공용 Gemini 에이전트 스킬 저장소

이 저장소는 우리 팀의 개발 표준과 컨벤션을 자동화하는 Gemini 에이전트 스킬들을 관리합니다. 모든 팀원은 이 저장소를 통해 최신화된 개발 가이드라인을 에이전트에게 주입할 수 있습니다.

## 🛠 포함된 스킬 목록

1.  **`team-blueprint-scaffold`**: 프로젝트 초기화 스킬
    *   Next.js + FastAPI + GCP 아키텍처 스캐폴딩.
    *   팀 표준 `GEMINI.md` (골든 룰) 자동 주입.
2.  **`source-sync-architect`**: 문서화 및 동기화 스킬
    *   기능 중심의 통합 README 및 상세 기술 문서 생성.
    *   코드 변경 사항 실시간 문서 동기화.
3.  **`test-standardization-engine`**: 테스트 표준화 스킬
    *   지능형 테스트 시나리오 추출 및 승인 프로세스.
    *   AAA 패턴 기반 테스트 작성 및 영구 리포트 생성.

## 🚀 설치 및 업데이트 방법

사내 Git 저장소에서 이 프로젝트를 클론한 후, 제공된 설치 스크립트를 실행하면 모든 스킬이 한 번에 설치됩니다.

```bash
# 1. 저장소 클론 (사내 Git 주소 사용)
git clone [저장소_URL]
cd [저장소_폴더명]

# 2. 통합 설치 스크립트 실행
chmod +x setup.sh
./setup.sh
```

설치가 완료되면 Gemini CLI에서 다음 명령을 실행하여 스킬을 활성화하세요.
```bash
/skills reload
```

## ⚠️ 주의 사항

*   **개별 설정**: API Key, GCP 서비스 계정 키(JSON) 등 보안 민감 정보는 스킬에 포함되어 있지 않습니다. 프로젝트 초기화(`scaffold`) 시 에이전트의 안내에 따라 개별적으로 경로를 지정해 주세요.
*   **업데이트**: 팀 컨벤션이 변경되어 공지가 올라오면, 이 저장소에서 `git pull`을 수행한 후 `./setup.sh`를 다시 실행하세요.

---
*문의: 팀장 / 시니어 개발자*

`````

### `setup.sh`

`````sh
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

`````