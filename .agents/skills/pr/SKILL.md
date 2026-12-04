---
name: pr
description: 로컬 검증 스크립트 실행 후 커밋, 푸시, PR 생성을 수행한다.
---

1. 현재 브랜치가 `main`이면 중단한다. 브랜치 이름에서 이슈 번호를 추출하고 `git remote -v`로 `origin`이 `CurtTJLee/arirang`인지 확인한다.
2. 완료 조건 충족 여부, 디버그 코드 및 비밀정보 포함 여부를 자체 점검한다.
3. `bash scripts/check.sh`를 실행해 린트·테스트·빌드가 모두 통과하는지 확인한다.
4. `<type>(#<번호>): 설명` 형식으로 커밋 후 `origin` 브랜치로 push 한다.
5. `gh pr create -R CurtTJLee/arirang --title "[#<번호>] 설명"`으로 PR을 생성하고 본문에 `Closes #<번호>`를 포함한다.
