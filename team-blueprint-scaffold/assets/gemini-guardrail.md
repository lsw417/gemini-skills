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
