---
name: retro
description: 최근 머지된 PR과 커밋 이력을 모아 Notion 회고 초안을 작성한다.
---

1. `gh pr list -R CurtTJLee/arirang --state merged --limit 10`과 최근 `git log`를 수집한다.
2. 완료한 기능, 기술적 트러블슈팅, 에이전트가 반복한 실수, 다음 주 개선점을 정리한다.
3. 초안 승인 후 Notion 회고 페이지에 기록하고, 재발 방지 규칙은 `AGENTS.md` 업데이트로 제안한다.
