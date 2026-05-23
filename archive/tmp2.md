# Export: 01_source-sync-architect

이 파일은 프로젝트 복원을 위한 백업 파일입니다. 아래의 파일 경로와 내용을 참고하여 동일하게 구성할 수 있습니다.

### `source-sync-architect/SKILL.md`

`````md
---
name: source-sync-architect
description: 소스코드 분석을 통해 기능 중심의 통합 문서(Master README)를 생성하고, 화면(Frontend), 백엔드(Backend), 주요 개념(Core Concepts)별 상세 기술 문서를 실시간으로 동기화합니다. 기능 요약, 스크린샷, API 스펙, 테스트 시나리오를 하나로 묶어 관리합니다.
---

# Source-Sync Architect

이 스킬은 **'기능(Feature)'**을 중심으로 한 통합 문서화 엔진입니다. 각 기능의 목적과 시각적 증거를 담은 메인 문서와, 코드에서 직접 추출된 상세 기술 명세(영역별 문서)를 유기적으로 연결하여 관리합니다.

## 핵심 가치
- **Feature-Centric**: 개별 파일이 아닌 '사용자 기능' 단위로 모든 정보(화면, API, 모델, 테스트)를 통합합니다.
- **Master-Detail Structure**: 한눈에 보는 요약(Master README)과 코드 기반의 깊이 있는 명세(Detail Docs)를 병행합니다.
- **Living Document**: 코드 변경 시 관련 영역의 문서가 즉각 동기화되어 문서와 실제 구현의 격차(Drift)를 없앱니다.

## 수행 프로세스 (Workflow)

### 1. 기능 패키지 구조 (Directory Structure)
모든 기능은 `docs/features/{sequence}_{feature_name}/` 하위에 패키징됩니다.
- `README.md`: 메인 통합 문서 (개요, 스크린샷, 핵심 요약)
- `frontend.md`: 화면 아키텍처, Props/State, E2E 테스트 상세
- `backend.md`: 상세 API 명세, 데이터 모델, 단위 테스트 상세
- `concepts.md`: 핵심 비즈니스 로직, 용어 사전, 정책 시각화

### 2. 하이브리드 동기화 모드
- **초기화 (Initialize)**: 새로운 기능을 만들 때 4종의 문서를 동시에 스캐폴딩합니다.
- **부분 동기화 (Partial Sync)**: 특정 영역(예: 백엔드) 코드만 변경된 경우, 전체 문서가 아닌 해당 상세 문서(`backend.md`)만 정밀 갱신합니다.
- **통합 업데이트 (Full Update)**: 기능 완성 후 메인 README의 스크린샷과 상태 배지를 일괄 업데이트합니다.

## 영역별 문서화 및 추출 규칙

#### A. 메인 통합 문서 (Master README)
- **내용**: 개발 의도, 기능 설명, **최신 스크린샷(Playwright)**, 영역별 상세 문서 링크, 전체 구현 상태 배지.
- **템플릿**: `references/feature_main_template.md`

#### B. 화면 상세 (Frontend Detail)
- **내용**: UI 컴포넌트 트리, 핵심 상태값, **E2E 테스트 시나리오 및 성공 기준**.
- **템플릿**: `references/frontend_sync_template.md`

#### C. 백엔드 상세 (Backend Detail)
- **내용**: **구체적 API 명세(Header, 상세 I/O)**, DB 모델 리니지, **단위 테스트 목적 및 성공 기준**.
- **템플릿**: `references/backend_sync_template.md`

#### D. 주요 개념 상세 (Concept Detail)
- **내용**: 비즈니스 정책(Policy), 용어 사전, Mermaid 기반 로직 시각화.
- **템플릿**: `references/concept_template.md`

## 활용 가이드
- "신규 기능 '결제 시스템'에 대한 통합 문서를 만들어줘"라고 요청하면, 메인 README와 3종의 상세 문서를 생성합니다.
- "코드 수정했으니 백엔드 명세만 최신화해줘"라고 요청하면 `backend.md`를 정밀 갱신하고 메인 README의 상태를 업데이트합니다.

## 참조 템플릿
- [메인 통합 문서 템플릿](references/feature_main_template.md)
- [화면 상세 템플릿](references/frontend_sync_template.md)
- [백엔드 상세 템플릿](references/backend_sync_template.md)
- [주요 개념 템플릿](references/concept_template.md)

`````

### `source-sync-architect/references/backend_sync_template.md`

`````md
# [기능명] - 백엔드 명세 (Backend Specification)

## 1. 개요 및 개발 의도 (Overview & Intent)
### 1.1 기능 요약
[이 API/로직이 제공하는 핵심 백엔드 기능 설명]

### 1.2 개발 의도
*   **목적**: [비즈니스 로직의 구현 이유]
*   **해결 방안**: [기술적으로 어떻게 문제를 풀었는지]

## 2. API 레퍼런스 (API Specification)

### 2.1 [API 명칭]
*   **Endpoint**: `[METHOD] [Path]`
*   **보안 및 헤더**:
    *   `Authorization`: [Bearer JWT / API Key]
    *   `Content-Type`: `application/json`
*   **요청 파라미터/본문 (Input)**:
    | 필드명 | 타입 | 필수 | 제약 조건 | 비즈니스 설명 |
    | :--- | :--- | :---: | :--- | :--- |
    | | | | | |
*   **응답 구조 (Output)**:
    | 필드명 | 타입 | 비즈니스 설명 |
    | :--- | :--- | :--- |
    | | | |
*   **응답 예시**:
    *   **Success (200)**: `json { ... }`
    *   **Error (400)**: `json { "error": "Invalid input" }`

## 3. 데이터 모델 및 리니지 (Data Model & Lineage)
### 3.1 연관 테이블 (Table: [table_name])
*   `[field_name]`: [Type] - [Description]

## 4. 단위 테스트 명세 (Unit Test Specifications)
### 4.1 테스트 대상 및 목적
*   **테스트 대상**: `[ClassName/FunctionName]`
*   **테스트 목적**: [검증하고자 하는 특정 비즈니스 로직/에지 케이스]

### 4.2 테스트 시나리오 및 성공 기준
*   **시나리오**: [예: "유효하지 않은 입력값에 대해 예외 처리 확인"]
*   **성공 기준 (Assertion)**:
    *   [ ] 예상되는 에러 코드 반환
    *   [ ] DB 상태 변화 확인 (Mocking 검증)
    *   [ ] 특정 서비스 메서드 호출 여부

---
*동기화 상태: [Synced / Drift Detected / Outdated]*
*소스코드 참조: `[path/to/service_or_controller]`*

`````

### `source-sync-architect/references/concept_template.md`

`````md
# [기능명] - 주요 개념 (Core Concepts)

## 1. 도메인 용어 사전 (Domain Glossary)
| 용어 | 정의 | 비즈니스 맥락 |
| :--- | :--- | :--- |
| | | |

## 2. 비즈니스 규칙 및 정책 (Business Rules & Policies)
*   **[Rule 1]**: [상세 설명 및 제약 사항]
*   **[Rule 2]**: [상세 설명 및 제약 사항]

## 3. 로직 시각화 (Logic Visualization)
```mermaid
graph TD
    A[시작] --> B{조건 확인}
    B -- Yes --> C[처리 A]
    B -- No --> D[처리 B]
```

---
*소스코드 참조: `[path/to/constants_or_types]`*

`````

### `source-sync-architect/references/feature_main_template.md`

`````md
# [기능명] (Feature Name)

## 1. 개요 및 개발 의도 (Overview & Intent)
### 1.1 기능 요약
[이 기능이 사용자에게 제공하는 핵심 가치와 기능 설명]

### 1.2 개발 의도
*   **목적**: [왜 이 기능을 개발했는가]
*   **해결하는 문제**: [기존의 어떤 불편함이나 버그를 해결하는가]

## 2. 시각적 증거 (Visual Evidence)
![[기능명] 대표 화면](./screenshot.png)
*최근 업데이트: YYYY-MM-DD (자동 캡처)*

## 3. 기능 구성 요소 (Feature Components)
| 영역 | 주요 내용 | 상세 명세 |
| :--- | :--- | :---: |
| **Frontend** | UI 아키텍처, 상태 관리, E2E 테스트 | [상세 보기](./frontend.md) |
| **Backend** | API 스펙, 데이터 모델, 단위 테스트 | [상세 보기](./backend.md) |
| **Concepts** | 비즈니스 로직, 정책, 용어 사전 | [상세 보기](./concepts.md) |

## 4. 구현 및 테스트 상태 (Status)
*   **구현 상태**: [Status Badge: Synced / Drifted]
*   **테스트 상태**: [Unit: PASS / E2E: PASS]
*   **마지막 동기화**: YYYY-MM-DD HH:mm (Source-Sync Architect)

---
*관련 리포트는 [reports/](./reports) 폴더를 참조하세요.*

`````

### `source-sync-architect/references/frontend_sync_template.md`

`````md
# [기능명] - 화면 명세 (Frontend Specification)

## 1. 개요 및 개발 의도 (Overview & Intent)
### 1.1 기능 요약
[이 화면이 제공하는 핵심 기능 설명]

### 1.2 개발 의도
*   **목적**: [왜 이 화면을 만들었는지, 어떤 사용자 문제를 해결하는지]
*   **비즈니스 가치**: [이 화면을 통해 얻고자 하는 비즈니스 목표]

## 2. 시각적 증거 (Visual Evidence)
![[화면명] 최신 스크린샷](./[image_name].png)
*최근 업데이트: YYYY-MM-DD*

## 3. UI 아키텍처 및 상태 (UI Architecture & State)
### 3.1 컴포넌트 구조
*   `[MainComponent]`: [설명]
    *   `[SubComponentA]`: [설명]

### 3.2 핵심 상태 및 Props (State & Props)
| 대상 | 데이터 명칭 | 타입 | 설명 |
| :--- | :--- | :--- | :--- |
| Props | | | |
| State | | | |

## 4. E2E 테스트 명세 (E2E Test Specifications)
### 4.1 사용자 시나리오 (User Journey)
1. [시작 단계]
2. [중간 액션]
3. [최종 목표 달성]

### 4.2 테스트 목적 및 성공 기준
*   **테스트 목적**: [무엇을 검증하기 위한 시나리오인지]
*   **성공 기준 (Assertion)**:
    *   [ ] 특정 요소 렌더링 확인
    *   [ ] 네트워크 요청 성공 여부
    *   [ ] 페이지 리다이렉션 결과

---
*동기화 상태: [Synced / Drift Detected / Outdated]*
*소스코드 참조: `[path/to/component]`*

`````

### `source-sync-architect/references/report_template.md`

`````md
# 테스트 실행 리포트 (Test Execution Report)

## 1. 개요
*   **테스트 일시**: YYYY-MM-DD
*   **테스트 환경**: [Local / Dev / Prod]
*   **수행자**: [Name/Agent]

## 2. 테스트 결과 요약
| 시나리오 ID | 시나리오 명칭 | 결과 | 비고 |
| :--- | :--- | :---: | :--- |
| TC-01 | | **PASS** | |
| TC-02 | | **FAIL** | [실패 원인 요약] |

## 3. 상세 실패 내역 (있는 경우)
*   **TC-XX**: [오류 로그 또는 스크린샷 링크]

## 4. 종합 의견
[테스트 결과에 따른 안정성 평가 및 개선 제안]

`````