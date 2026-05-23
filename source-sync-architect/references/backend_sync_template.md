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
