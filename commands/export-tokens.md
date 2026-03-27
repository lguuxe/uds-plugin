---
description: Figma 변수를 UDS 네이밍 기준 W3C DTCG JSON + CSS로 익스포트한다
---

# /uds:export-tokens

Figma 파일의 변수를 UDS 토큰 규칙에 맞게 추출하고 변환합니다.

## 사용법

```
/uds:export-tokens $ARGUMENTS
```

`$ARGUMENTS`: Figma 파일 URL (생략 시 현재 파일 기준)

## 실행 순서

1. `uds-foundation` 스킬 → Token Architecture, Naming Convention 확인
2. `get_variable_defs`로 Figma 변수 추출
3. UDS 네이밍 검증 (`--uds-{category}-{role}-{variant}`)
4. Light/Dark 분리
5. W3C DTCG JSON 생성 → `tokens.json`
6. CSS 생성 → `theme-light.css`, `theme-dark.css`, `:root` 블록
