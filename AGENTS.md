# 1인 개발 작업 규칙

## 기술 스택 및 구조
- Frontend: 정적 웹 앱 (frontend/) → Azure Static Web Apps 배포
- Backend: Python FastAPI + uv (backend/) → Docker 컨테이너 → Azure Container Apps 배포
- Database: PostgreSQL (로컬 Docker / 운영 Azure Database for PostgreSQL)

## 공통 검증 명령어 (PR 생성 전 필수 실행)
- bash scripts/check.sh

## 작업 단위 및 브랜치·커밋·PR 규칙
- 이슈 1개 = 브랜치 1개 = PR 1개. 범위 밖 수정은 새 GitHub Issue로 분리한다.
- 구현 전 반드시 수정 계획(변경 파일, API/DB 영향, 테스트 방법)을 먼저 제시하고 승인받는다.
- 브랜치: <type>/gh-<이슈번호>-<영문-설명>   예) feat/gh-12-user-auth
- 커밋:   <type>(#<이슈번호>): 설명         예) feat(#12): FastAPI 헬스체크 및 CORS 설정 추가
- PR 제목: [#<이슈번호>] 설명               예) [#12] FastAPI 헬스체크 및 CORS 설정
- type: feat fix docs style refactor perf test build ci chore revert

## 도구 사용 및 보안 금지 사항
- 기획·아키텍처 조회 및 회고 기록은 Notion MCP를 사용한다.
- 이슈·PR·액션 확인은 gh CLI를 사용한다.
- 로컬 `arirang` 폴더에서 작업할 때 원격 저장소는 반드시 `CurtTJLee/arirang` (`origin`)만 사용하며, 다른 어떤 저장소로도 push하거나 PR을 생성하지 않는다. (이슈·PR·push 실행 전 `git remote -v`로 대상 저장소를 확인한다.)
- main 브랜치 직접 push, force push, --no-verify 사용을 금지한다.
- .env, 인증 키, 토큰, DB 접속 문자열을 읽거나 커밋하거나 대화창에 출력하지 않는다.
