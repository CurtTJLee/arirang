---
name: start
description: GitHub Issue 번호를 기반으로 작업 브랜치를 만들고 구현 계획을 수립한다. (예: /start 12)
---

1. `git status`로 미커밋 변경사항이 없는지 확인하고, `git remote -v`로 `origin`이 `CurtTJLee/arirang`인지 확인한다.
2. `gh issue view <번호> -R CurtTJLee/arirang`와 관련 `specs/` 문서, `AGENTS.md`를 읽는다.
3. `main`을 최신화한 뒤 `<type>/gh-<번호>-<영문-설명>` 브랜치를 생성한다.
4. 변경할 파일, DB 마이그레이션 여부, 테스트 방법을 제시하고 승인 전까지 코드를 수정하지 않는다.
