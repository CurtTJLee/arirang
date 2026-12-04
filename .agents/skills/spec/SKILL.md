---
name: spec
description: Notion 기획서를 읽어 구현 스펙 문서와 GitHub Issue 목록을 생성한다.
---

1. Notion MCP로 지정된 기획·아키텍처 페이지를 읽는다. 문제 정의, 아키텍처, 완료 조건 중 빠진 항목이 있으면 먼저 질문한다.
2. `specs/<기능명>/` 아래에 `spec.md`(요구사항·범위 밖), `plan.md`(프론트·FastAPI·DB 설계), `tasks.md`(작업 분할)를 작성한다.
3. 생성할 GitHub Issue 목록을 표로 보여 주고 승인받은 뒤 `gh issue create -R CurtTJLee/arirang`로 등록한다.
4. `tasks.md`에 발급된 이슈 번호를 기록한다.
