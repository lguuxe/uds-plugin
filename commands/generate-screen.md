---
description: 화면 유형을 받아 UDS 패턴 기반으로 Figma 화면을 생성한다
---

# /uds:generate-screen

UDS 화면 패턴 카탈로그 기반으로 Figma에 화면을 생성합니다.

## 사용법

```
/uds:generate-screen $ARGUMENTS
```

`$ARGUMENTS`: 화면 유형 또는 설명 (예: "회원가입 폼", "요금 대시보드", "상품 목록")

## 실행 순서

1. `uds-screen-gen` 스킬 → 화면 패턴 카탈로그에서 패턴 매칭
2. `uds-screen-gen` 스킬 → 컴포넌트 카탈로그에서 컴포넌트 선택
3. `uds-figma-write` 스킬 → 라이브러리 컴포넌트 탐색 (0단계 필수)
4. `uds-screen-gen` 스킬 → 토큰 퀵 레퍼런스로 수치 확인
5. Figma write 실행
6. `get_screenshot`으로 결과 검증
