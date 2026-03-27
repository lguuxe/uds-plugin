---
description: Figma URL을 받아 UDS 규칙 기반 React 컴포넌트로 변환한다
---

# /uds:implement-design

Figma 디자인을 UDS 토큰 기반 React + TypeScript 컴포넌트로 변환합니다.

## 사용법

```
/uds:implement-design $ARGUMENTS
```

`$ARGUMENTS`: Figma 프레임/컴포넌트 URL

## 실행 순서

1. `get_design_context` + `get_screenshot` 실행
2. `uds-screen-gen` 스킬 → 토큰 퀵 레퍼런스로 토큰 매핑
3. `uds-foundation` 스킬 → 상세 토큰 및 컴포넌트 네이밍 참조
4. React + TypeScript 컴포넌트 생성 (CSS Custom Properties 사용)
5. WCAG AA 접근성 체크 (색상 대비 4.5:1, 포커스 표시)
