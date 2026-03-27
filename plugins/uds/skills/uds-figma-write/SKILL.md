---
description: >
  UDS 기준으로 Figma 캔버스에 write할 때의 워크플로우 및 라이브러리 규칙.
  Figma MCP write 툴 사용 시 반드시 이 순서를 따른다.
  화면 구조와 토큰은 uds-screen-gen 스킬 참조.
---

# UDS Figma Write 워크플로우

## 사용 라이브러리 (이 4개만, 다른 라이브러리 사용 금지)

| 라이브러리 | 용도 |
|-----------|------|
| **Core Component v.~** | Button, Chip, Card, TableRow, Input, Tab 등 모든 UI 컴포넌트 |
| **Core Foundation v.~** | 컬러, 타이포그래피, 스페이싱 토큰/스타일 |
| **Core Icon Library** | 모든 아이콘 |
| **Core Illust Library** | 일러스트레이션 에셋 |

버전(v.~)은 현재 파일에 연결된 최신 버전 사용.

---

## 필수 워크플로우 (절대 순서 변경 금지)

### 0단계: 라이브러리 컴포넌트 탐색 (write 전 필수)

직접 프레임을 만들기 전에 반드시 먼저 실행한다.

1. 현재 Figma 파일에 `get_design_context` 실행
2. 필요한 컴포넌트를 위 4개 라이브러리에서 탐색
   - UI 컴포넌트 → **Core Component** 우선
   - 아이콘 → **Core Icon Library** 전용
   - 일러스트 → **Core Illust Library** 전용
   - 토큰/스타일 → **Core Foundation** 전용
3. **파일 내 기존 인스턴스가 있으면** → 복사해서 재배치 (가장 권장)
4. **없으면** → 사용자에게 고지: "Core Library에서 '[컴포넌트명]'을 직접 가져올 수 없습니다. Figma에서 파일에 한 번 추가해 주시면 이후 사용 가능합니다."
5. **그래도 진행해야 하면** → UDS 스펙 기반 직접 프레임 생성

#### 절대 금지
- 라이브러리 탐색 없이 바로 프레임/텍스트로 만들기
- 위 4개 외 다른 라이브러리 사용
- 라이브러리에 있는 컴포넌트를 새로 직접 그리기
- 컴포넌트를 detach해서 수정하기

### 1단계: 디자인 컨텍스트 확인

1. `get_design_context` — 대상 노드 구조화 정보 fetch
2. 응답이 크면 `get_metadata`로 고수준 노드 맵 확인 후 필요한 노드만 재fetch
3. `get_screenshot` — 시각적 레퍼런스 확인
4. UDS 토큰 매핑 → `uds-screen-gen` 스킬의 토큰 퀵 레퍼런스 참조
5. Figma에서 1:1 시각적 일치 검증 후 완료

---

## Figma Write 시 UDS 토큰 매핑

토큰 값은 `uds-screen-gen` 스킬의 토큰 퀵 레퍼런스 참조.

---

## write 시 주의사항

- **모듈 너비 402px 절대 고정**
- **fontFamily 항상 Pretendard**
- **Primitive 값 직접 사용 금지** — UDS Semantic Token 기준으로 fills/strokes 설정
- **fill은 변수 바인딩** — 하드코딩 색상 사용 금지
- State Layer: 밝은 배경 → alpha-black 16%, 어두운 배경 → alpha-white 16%
- 그림자: Menu/Tooltip=level1, Header/BottomNav=level2, Dialog/BottomSheet/Snackbar=level3
- Figma write 후 반드시 `get_screenshot`으로 결과 확인
