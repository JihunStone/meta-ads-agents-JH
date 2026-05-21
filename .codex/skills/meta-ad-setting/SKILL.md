---
name: meta-ad-setting
description: "Meta/Facebook 광고 세팅을 전략, Ads Manager 운영 가이드, Marketing API 자동화 설계, 픽셀/CAPI/정책 QA까지 안전 기본값으로 진행합니다."
---

# Meta Ad Setting Skill

Use `$meta-ad-setting` when the user asks for Meta/Facebook ad setup, campaign structure, Ads Manager operating steps, Pixel/CAPI measurement QA, or Marketing API / Business SDK automation design.

## 역할

이 스킬은 Meta 범용 광고 세팅을 다음 3단계로 다룹니다.

1. **전략/체크리스트**: 목표, 퍼널, 캠페인 구조, 타깃, 소재, 예산, 테스트 설계
2. **Ads Manager 운영 가이드**: 관리자 화면 기준 단계별 세팅, 네이밍, 최적화 이벤트, 게재 위치, 검수 전 QA
3. **API 자동화 설계**: Meta Marketing API / Business SDK 기준 생성·수정·리포팅 자동화 구조, 권한, 토큰, 버전, 드라이런, 롤백

실제 광고비 집행이나 캠페인 활성화가 아니라, 안전한 설계/가이드/검증을 기본 목적으로 합니다.

## 입력 브리프 템플릿

가능하면 아래 정보를 수집하거나, 부족한 정보는 `가정`으로 명확히 표시합니다.

- 목표/KPI: 구매, 리드, 트래픽, 앱 설치, 메시지, 인지도 등
- 제품/서비스: 업종, 가격대, 핵심 오퍼, 차별점
- 지역/언어: 국가, 도시, 언어, 통화, 시간대
- 예산/일정: 일예산/총예산, 테스트 기간, 스케일 기준
- 전환 이벤트: Pixel/CAPI 이벤트명, 최적화 이벤트, 퍼널 단계
- 랜딩페이지/폼: URL, 구매/문의 경로, 이벤트 설치 위치
- 소재 보유 현황: 이미지, 영상, UGC, 카피, 썸네일, 금지 표현
- 계정 준비 상태: Business Manager, 광고 계정, Page/Instagram, Pixel, CAPI, 도메인 인증, 결제, 권한
- API 준비 상태: 앱, 시스템 사용자, 액세스 토큰, 권한(예: ads_management, ads_read, business_management), SDK 언어, Graph API 버전
- 규제/정책 리스크: 의료/건강, 금융, 고용, 주택, 신용, 정치, 식품/건기식, 미성년자, 민감 특성

## 출력 계약

작업 결과는 상황에 맞춰 아래 섹션을 포함합니다.

### 1. 캠페인 전략/구조안

- 캠페인 목표와 최적화 이벤트 선택 이유
- 캠페인 / Ad Set / Ad / Creative 구조
- 타깃 가설, 제외 타깃, 리타겟팅/룩어라이크 사용 여부
- 예산 배분, 테스트 기간, 성공/중단 기준
- 소재 매트릭스: 메시지 각도, 포맷, 후킹, CTA

### 2. Ads Manager 단계별 세팅 가이드

- Business/광고 계정/Page/Instagram/Pixel 준비 확인
- 캠페인 생성 단계
- Ad Set 세팅: 위치, 연령, 언어, 타깃, 게재 위치, 예산, 일정, 최적화 이벤트
- Ad 세팅: 크리에이티브, 카피, URL, UTM, CTA
- 게시 전 QA: 미리보기, 이벤트 매칭, 정책 리스크, 예산/일정, 상태값 확인

### 3. API 자동화 설계안

- 사용할 공식 기준: Meta Marketing API, Business SDK(Node.js/Python 등), 공식 Postman collection
- 객체 모델: Campaign -> Ad Set -> Ad Creative -> Ad -> Insights
- 권한/자산 준비: ad account, business, Page/IG, Pixel, app, system user, 필요한 permissions
- 토큰/시크릿 처리: 토큰 저장 금지, 환경변수/시크릿 매니저 사용, 로그 마스킹
- 버전 고정: Graph API 버전과 확인일 기록
- 드라이런: payload preview, validation, diff, human approval gate
- 실행 안전장치: 기본 `PAUSED`, idempotency/naming guard, rate-limit/backoff, rollback/deactivation plan
- 리포팅: Insights 조회, breakdown, attribution window, 지표 정의

### 4. 픽셀/CAPI/이벤트/권한/심사 QA 체크리스트

- Pixel 설치 및 이벤트 매니저 진단
- CAPI 중복 제거(event_id), match quality, server/browser 이벤트 매칭
- 도메인 인증, Aggregated Event Measurement, 우선순위 이벤트
- 앱/시스템 사용자/광고 계정/Page/Pixel 권한
- App Review 또는 Business verification 필요성
- 광고 심사 정책, 랜딩페이지 일관성, 금지/제한 표현
- UTM, 전환 추적, 대시보드/알림

## 안전 규칙

- 실제 광고 집행 금지: 사용자 명시 승인 없이는 캠페인 생성, 예산 변경, 광고 활성화, 결제 영향 작업을 하지 않습니다.
- 토큰 저장 금지: 액세스 토큰, 앱 시크릿, 쿠키, 결제 정보, 개인 계정 정보를 파일이나 노트에 저장하지 않습니다.
- API 호출 전 승인: 읽기 전용 조회를 포함해 외부 Meta API 호출이 필요한 경우, 호출 목적/엔드포인트/권한/영향을 설명하고 사용자 승인을 받습니다.
- 기본 `PAUSED`: 생성 예시, payload, SDK 코드, 운영 절차는 기본적으로 `PAUSED` 상태를 사용합니다.
- 공식 문서 최신성 확인: 구현 수준의 API/SDK 안내 전에는 최신 공식 Meta 문서 또는 공식 upstream을 확인하고 확인일과 URL을 결과에 포함합니다.
- 고위험 업종/표현: 의료, 건강, 금융, 고용, 주택, 신용, 정치, 식품/건기식, 미성년자, 민감 특성이 감지되면 별도 리스크 섹션을 먼저 작성합니다.

## 공식 참고 시작점

2026-05-21에 확인한 시작점입니다. 실제 답변 시에는 현재 날짜 기준으로 다시 확인합니다.

- Meta official Postman Marketing API workspace: https://www.postman.com/meta/facebook-marketing-api/overview
- facebook-nodejs-business-sdk: https://github.com/facebook/facebook-nodejs-business-sdk
- facebook-python-business-sdk: https://github.com/facebook/facebook-python-business-sdk

## 검증 루프

최종 답변 전 아래를 확인합니다.

- 전략/구조안, Ads Manager 가이드, API 자동화 설계, QA 체크리스트 중 요청 범위에 맞는 섹션이 모두 있는가?
- 실제 광고 활성화나 광고비 집행처럼 읽힐 수 있는 표현이 없는가?
- 모든 생성/수정 예시는 기본 `PAUSED` 또는 드라이런인가?
- 토큰/시크릿을 저장하거나 노출하라고 안내하지 않았는가?
- API/SDK 구현 세부사항은 공식 문서 최신성 확인 후 출처와 확인일을 표시했는가?
- 규제/정책 리스크가 있는 업종이면 별도 리스크 섹션을 넣었는가?
