# Export: 02_team-blueprint-scaffold

이 파일은 프로젝트 복원을 위한 백업 파일입니다. 아래의 파일 경로와 내용을 참고하여 동일하게 구성할 수 있습니다.

### `team-blueprint-scaffold/SKILL.md`

`````md
---
name: team-blueprint-scaffold
description: 팀 표준 Next.js + FastAPI + GCP 아키텍처를 기반으로 새로운 프로젝트를 스캐폴딩합니다. /{카테고리}/{앱이름} 라우팅 규칙과 팀의 골든 룰(GEMINI.md), 그리고 표준화된 4종 문서 양식을 자동으로 주입하여 일관된 개발 환경을 구축합니다.
---

# Team Blueprint Scaffold

팀의 표준 기술 스택과 운영 컨벤션을 내재화한 프로젝트 초기화 스킬입니다. 단순히 코드를 생성하는 것을 넘어, 에이전트가 향후 작업을 수행할 때 지켜야 할 '헌법'(`GEMINI.md`)과 일관된 보고 체계를 위한 **표준 문서 양식**을 함께 주입합니다.

## 핵심 가치
- **Standardized Foundation**: Next.js, FastAPI, GCP 설정을 팀 표준에 맞게 자동 구성합니다.
- **Routing Enforcement**: `{카테고리}/{앱이름}` 접두어를 모든 라우팅 설정에 자동 주입합니다.
- **Unified Documentation**: 기능정의서, 구현보고서 등 4종의 표준 양식을 제공하여 보고 체계를 일원화합니다.
- **Golden Rules Injection**: 에이전트 가이드라인(`GEMINI.md`)을 생성하여 작업 절차와 규칙을 강제합니다.

## 수행 프로세스 (Workflow)

### 1. 정보 수집 (Checklist)
스킬 실행 시 사용자에게 다음 정보를 요청하여 변수로 활용합니다.
- **App Category**: (예: `admin`, `service`)
- **App Name**: (예: `payment`, `dashboard`)
- **GCP Credential Path**: 로컬 개발용 서비스 계정 키 파일 경로.

### 2. 프로젝트 스캐폴딩 (Scaffolding)
`assets/`의 템플릿을 사용하여 다음 구조를 생성합니다.
- **`frontend/`**: Next.js 뼈대 생성 및 `next.config.js`의 `basePath` 자동 치환.
- **`backend/`**: FastAPI 뼈대 생성 및 `root_path` 자동 치환.
- **`docs/`**: 다음 4종의 표준 문서 양식을 포함하여 폴더 구조를 생성합니다.
    - `기능정의서`: `functional-spec-template.md` 사용.
    - `구현보고서`: `implementation-report-template.md` 사용.
    - `작업수행이력서`: `task-history-template.md` 사용.
    - `수정영향도보고서`: `impact-analysis-template.md` 사용.
- **`deploy/`**: `cloudbuild.yaml`, `Dockerfile` 템플릿 생성.
- **`PROJECT.md`**: 작업자 지시사항 파일 생성.

### 3. 규약 주입 (Guardrails)
프로젝트 루트에 `GEMINI.md`를 생성하여 팀의 8단계 개발 프로세스와 GCP 명명 규칙 등을 강제합니다.

## 활용 가이드
- "신규 프로젝트 'admin' 카테고리의 'user-manager' 앱을 세팅해줘"라고 요청하세요.
- 생성 완료 후 `docs/` 폴더 내의 양식들이 팀 표준 항목(필수 가이드 주석 포함)을 갖추고 있는지 확인하세요.
- 에이전트는 향후 모든 작업을 이 표준 양식에 맞추어 기록하게 됩니다.

## 참조 템플릿
- [팀 표준 규약 템플릿](assets/gemini-guardrail.md)
- [기능정의서 양식](assets/functional-spec-template.md)
- [구현보고서 양식](assets/implementation-report-template.md)
- [작업수행이력서 양식](assets/task-history-template.md)
- [수정영향도보고서 양식](assets/impact-analysis-template.md)

`````

### `team-blueprint-scaffold/assets/backend-template/main.py`

`````py
from fastapi import FastAPI

app = FastAPI(
    title="{app_name}",
    root_path="/{category}/{app_name}"
)

@app.get("/health")
async def health_check():
    return {"status": "ok", "app": "{app_name}"}

`````

### `team-blueprint-scaffold/assets/frontend-template/next.config.js`

`````js
import next from 'next';

/** @type {import('next').NextConfig} */
const nextConfig = {
  basePath: '/{category}/{app_name}',
  reactStrictMode: true,
  // 팀 공통 설정 추가
};

export default nextConfig;

`````

### `team-blueprint-scaffold/assets/functional-spec-template.md`

`````md
# [기능명] - 기능정의서 (Functional Specification)

## 1. 개요 및 개발 의도 (Context & Intent)


## 2. 핵심 시나리오 (Happy Path)


## 3. 예외 처리 및 제약 사항 (Exceptions & Policies)


## 4. 화면 및 컴포넌트 정의 (UI/UX)


---
*Status: Draft / Reviewed*
*Reference: [PROJECT.md](../../PROJECT.md)*

`````

### `team-blueprint-scaffold/assets/gemini-guardrail.md`

`````md
# Team Standard Guardrails

## 1. 아키텍처 및 라우팅 (Architecture & Routing)
*   **기본 구조**: 프로젝트 루트는 `frontend/`, `backend/`, `docs/`, `deploy/`의 4개 폴더 구조를 엄격히 준수한다.
*   **라우팅 접두어 (Prefix)**: 모든 웹 페이지 및 API 엔드포인트는 반드시 `/{category}/{app_name}`으로 시작해야 한다.
    *   Frontend: `next.config.js`의 `basePath` 확인.
    *   Backend: FastAPI의 `root_path` 확인.

## 2. 브랜치 및 소스 컨트롤 (Branching & Source Control)
*   **브랜치 전략**: `main` 브랜치에서 직접 작업하지 않는다. 반드시 `feature/{app_name}-{feature_name}` 형식의 브랜치를 생성하여 작업한다.
*   **커밋 규칙**: 커밋 메시지 본문에 작업 날짜를 포함한다.
*   **Push 금지**: 에이전트는 직접 `git push`를 수행하지 않는다. 작업 완료 후 인간 개발자에게 알리고 Push를 요청한다.

## 3. 데이터베이스 (Cloud SQL PostgreSQL)
*   **스키마 격리**: 반드시 `{app_name}` 전용 스키마를 생성하여 사용한다. `public` 스키마 사용은 절대 금지한다.
*   **마이그레이션 (Alembic)**: 마이그레이션 스크립트 생성 시 파괴적 변경(Drop/Alter) 유무를 반드시 자가 검증하고, 인간의 컨펌 후에만 실행한다.
*   **환경 구분**: `sb` (Sandbox), `dev` (QA), `prd` (Prod) 환경을 엄격히 구분하여 리소스를 관리한다.

## 4. 절차적 워크플로우 (The 8-Step Process)
모든 개발은 다음 순서를 엄격히 따른다:
1. 기능 정의 (브레인스토밍 포함) -> 2. 기능정의서 작성 -> 3. 테스트 시나리오 수립 -> 4. 기능 구현 -> 5. 구현 리포트 작성 -> 6. 테스트 수행 -> 7. 테스트 리포트 작성 -> 8. 사용 매뉴얼 작성.
*   **스킬 활용**: 문서화는 `source-sync-architect`, 테스트는 `test-standardization-engine` 스킬을 필수로 사용한다.
*   **의사결정**: 임의의 아키텍처 결정은 금지하며, 모호한 사항은 반드시 인간 개발자에게 질문하여 확정한다.

## 5. 인프라 및 GCP 명명 규칙
*   **환경 변수**: 로컬(`sb`)은 `.env`를 사용하되 에이전트는 `.env.example`만 관리한다. 실제 값은 인간이 채운다.
*   **배포**: `dev`, `prd` 배포는 반드시 `cloudbuild.yaml`을 통한 CI/CD 파이프라인으로 수행한다.
*   **GCP 명명 규칙**:
    *   GCS: `gcs-an3-{category}-{env}-{name}`
    *   SQL: `sql-an3-{category}-{env}-{name}`
    *   Run: `run-an3-{category}-{env}-{name}`
    *   Secret: `sm-an3-{category}-{env}-{name}`
    *   Repo (SR): `sr-{category}-dev-{app_name}` (항상 dev 사용)
    *   Registry (AR): `ar-an3-{category}-{dev|prd}-{image_name}` (sb 제외)

## 6. 에러 핸들링 및 로깅
*   **에러 핸들링**: 에러 응답 형식을 구현하기 전, 반드시 인간 개발자에게 표준 JSON 포맷 정의를 요청하고 그에 따라 구현한다.
*   **로깅**: Cloud Run 환경을 위해 모든 로그는 표준 출력(stdout/stderr)으로만 내보낸다. 파일 로깅은 금지한다.

---
*이 파일은 팀의 헌법과 같습니다. 모든 작업 수행 전 이 가이드라인을 먼저 정독하십시오.*

`````

### `team-blueprint-scaffold/assets/impact-analysis-template.md`

`````md
# [기능명] - 수정 영향도 보고서 (Impact Analysis Report)

## 1. 변경 대상 및 목적


## 2. 사이드 이펙트 분석 (Side Effects)


## 3. 검증 및 회귀 테스트 전략 (Verification)


---
*이 보고서는 승인 전까지 코드 수정을 진행하지 마십시오.*
*Reviewer Approval: [Pending / Approved]*

`````

### `team-blueprint-scaffold/assets/implementation-report-template.md`

`````md
# [기능명] - 구현보고서 (Implementation Report)

## 1. 구현 범위 요약


## 2. 핵심 결정 사항 (Key Decisions)


## 3. 테스트 및 검증 결과 (Test Status)

*   **Unit Test**: [PASS / FAIL]
*   **E2E Test**: [PASS / FAIL / N/A]
*   **Coverage**: [00]%

## 4. 리소스 리니지 (Resource Lineage)


---
*Last Updated: YYYY-MM-DD HH:mm*
*Sync Status: [Synced / Drifted]*

`````

### `team-blueprint-scaffold/assets/project-instruction-template.md`

`````md
# [PROJECT_NAME] 작업 가이드

## 프로젝트 개요
*   **카테고리**: {category}
*   **앱 이름**: {app_name}
*   **기본 경로**: `/{category}/{app_name}`

## 현재 진행 상황 및 특이사항
- (작업자가 이곳에 현재 진행 중인 태스크나 특이사항을 기록합니다.)

## 에이전트 지시사항
*   모든 작업 시 루트의 `GEMINI.md` 규약을 최우선으로 준수하십시오.
*   각 단계의 결과물은 `docs/` 폴더 내에 규정된 서식에 따라 작성하십시오.
*   GCP 리소스 생성 시 `sb` 환경 설정을 우선적으로 구성하십시오.

`````

### `team-blueprint-scaffold/assets/task-history-template.md`

`````md
# 작업수행이력서 (Task History / Kanban)

## 📋 현재 상태 요약
*   **Total Tasks**: 0
*   **Done**: 0
*   **In Progress**: 0
*   **Todo**: 0

---

## 🏗 작업 목록

### ✅ DONE (완료)

*   [YYYY-MM-DD] 태스크 명칭 (Agent: {agent_id})

### 🚀 DOING (진행 중)

*   [YYYY-MM-DD 시작] 태스크 명칭

### 📝 TODO (예정)

*   태스크 명칭

---
*이 문서는 에이전트 작업 시 실시간으로 업데이트되어야 합니다.*

`````