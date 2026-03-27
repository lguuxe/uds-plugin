---
description: >
  UDS 화면 생성 가이드 (10~13). 화면 생성 요청 시 항상 이 스킬을 먼저 참조한다.
  토큰 퀵 레퍼런스(13-gen-tokens)가 포함되어 있어 대부분의 경우 uds-foundation
  없이도 화면을 만들 수 있다. 상세 토큰이 필요할 때만 uds-foundation 참조.
---

# UDS Screen Generation Index

| 섹션 | 내용 | 빠른 이동 |
|------|------|---------|
| [생성 플로우](#생성-플로우) | 4단계 순서 | 10-gen-overview |
| [페이지 기본 구조](#페이지-기본-구조) | 최상위 프레임, onFrameHigh, 수직 스택 | 10-gen-overview |
| [모듈 구조](#모듈-구조) | 모듈 간격, 내부 gap | 10-gen-overview |
| [화면 패턴](#화면-패턴-카탈로그) | Form/Dashboard/List/Settings/Search/Detail/Overlay | 11-gen-patterns |
| [컴포넌트 카탈로그](#컴포넌트-카탈로그) | Navigation/Control/Content/Overlay + 선택 가이드 | 12-gen-components |
| [아이콘 사용 규칙](#아이콘-사용-규칙) | 검색, 교체, 자주 쓰는 아이콘 | 12-gen-components |
| [토큰 퀵 레퍼런스](#토큰-퀵-레퍼런스) | Color/Typography/Spacing/Radius/Shadow/상태 | 13-gen-tokens |

---

# 생성 플로우

```
1) 화면 유형 결정 → [화면 패턴 카탈로그]에서 패턴 매칭
2) 컴포넌트 선택 → [컴포넌트 카탈로그]에서 컴포넌트 확인
3) 토큰/레이아웃 → [토큰 퀵 레퍼런스]에서 수치 확인
4) 상세 토큰     → uds-foundation 스킬 참조 (필요 시)
```

---

# 페이지 기본 구조

## 최상위 프레임

| 속성 | 토큰 / 값 | 설명 |
|-----|----------|------|
| 너비 | 402px | 기준 레이아웃 너비 |
| 높이 | **HUG** (Auto) | 콘텐츠에 따라 자동 조절 |
| Fill | `--uds-color-frame-base-low` 또는 `high` | frame 토큰 사용 |
| 모서리 | `--uds-radius-none` (0px) | — |
| Layout | Vertical Auto Layout | — |
| itemSpacing | `--uds-spacing-gap-none` (0px) | 모듈 스택 |
| Clip Content | false | HUG이므로 클리핑 불필요 |

### Fill 토큰 체계

| 토큰 | 변수명 | Light | 사용 시점 |
|-----|-------|-------|----------|
| `frame-base-low` | `color/frame/base/low` | #FCFCFC | 폼, 상세, 설정 등 밝은 배경 |
| `frame-base-high` | `color/frame/base/high` | #F2F2F2 | 홈, 대시보드 등 카드와 배경 구분 필요 |

**frame-high 위 하위 요소 Fill:**

| 대상 | 토큰 | 변수명 | Light |
|-----|------|-------|-------|
| Card, Quick Menu, 카드형 영역 | `background-base-low` | `color/background/base/low` | #FCFCFC |

> Figma에서 fill에 **변수 바인딩**으로 적용 (하드코딩 금지).
> 최상위 프레임은 HUG. 뷰포트 표현(Shadow 패턴)에만 고정 874px 사용.
> 좌우 마진(20px)은 최상위 프레임이 아닌 **각 Module의 paddingLeft/Right**로 적용.

## onFrameHigh 규칙

| 최상위 Fill | 컴포넌트 variant | 설명 |
|-----------|----------------|------|
| `frame-base-low` | `onFrameHigh=false` | 밝은 배경 (기본) |
| `frame-base-high` | `onFrameHigh=true` | 어두운 배경 위 컴포넌트 |

**적용 대상:**

| 컴포넌트 | low (기본) variant key | high variant key |
|---------|---------------------|-----------------|
| `[OS Bar Top Navigation]` iOS | `485e1c7...` (onFrameHigh=false) | `71c3f7b...` (onFrameHigh=true) |
| `[Header]` align=left | `84bedfe...` (onFrameHigh=false) | `fd98771...` (onFrameHigh=true) |
| `[Header]` align=center | `999b29f...` (onFrameHigh=false) | `cdd3947...` (onFrameHigh=true) |
| `[Dropdown] Trigger` pill | `652431c...` | `e26c7d3...` |

**원칙**: frame-base-high이면 그 위 모든 컴포넌트는 `onFrameHigh=true` variant로 교체.

**Figma 변수 ID:**

| 변수명 | Variable ID |
|-------|------------|
| `color/frame/base/high` | `VariableID:0556d065.../7393:83` |

## 수직 스택

```
[OS Bar Top]           54px
[Header]               56px
[Module 1]             paddingTop: 40px (첫 모듈)
[Module 2]             paddingTop: 64px (이후 모듈)
[Module N]             ...
         ↕ spacer Fixed 40px (FILL 아님)
[CTA] 또는 [Bottom Nav]  121px / 90px
```

## CTA와 콘텐츠 사이 여백

```
[마지막 Module]
      ↕ spacer (FIXED 40px, layoutSizingVertical = 'FIXED', height = 40)
[CTA]
```

---

# 모듈 구조

```
[Module] (402px, paddingTop: 40|64, paddingLeft/Right: 20)
  ├─ [Module Header]        ← 모듈 타이틀
  │        ↕ gap-20
  └─ [Module Contents]
       ├─ 콘텐츠 A   ↕ gap
       └─ 콘텐츠 B
```

## 모듈 간 구분

| 방식 | 토큰 | 값 | 사용 시점 |
|-----|------|---|----------|
| 첫 모듈 상단 | `layout-y-40` | 40px | Header 바로 아래 첫 모듈 |
| 이후 모듈 상단 | `layout-y-64` | 64px | 두 번째 이후 기본 |
| 최대 분리 | `layout-y-80` | 80px | 청구서 등 강한 구분 |
| Divider thick | — | 12px | 명시적 섹션 구분선 |
| Divider thin | — | 1px | 모듈 내 항목 간 |
| 모듈 스택 gap | `gap-none` | 0px | 항상 0 |

## 모듈 내부 간격

### Module Header ↔ Module Contents

| 토큰 | 값 |
|-----|---|
| `gap-20` | 20px (기본) |
| `gap-24` | 24px (넓은) |

### Module Contents 내부

| 컴포넌트 | 토큰 | 값 |
|---------|------|---|
| Text Field ↔ Text Field | `gap-12` | 12px |
| Checkbox ↔ Checkbox | `gap-2` | 2px |
| Radio ↔ Radio | `gap-2` | 2px |
| Card ↔ Card | `gap-16` | 16px |
| Text Set Body ↔ Body | `gap-0` | 0px |
| 버튼 그룹 내 | `gap-8` | 8px |
| 텍스트 사이 | `gap-6` | 6px |

## 스크롤 + 고정 영역 (Shadow 패턴)

```
[뷰포트] (402 x 874, clips: true)
  ├─ [스크롤 콘텐츠] (y 오프셋)
  ├─ [Gnb] (고정, y: 0)
  └─ [CTA] (고정, y: 753)
```

---

# 화면 패턴 카탈로그

## 1. Form 계열

**Step Form** (단계별 입력): `[OS Bar] → [Header] left → [Indicator] Progress + [Module Header] hero → [Module Contents] 입력조합 → [CTA] "다음으로"`

| 변형 | 컴포넌트 |
|-----|---------|
| 텍스트 입력 | `[Text Field Group]` |
| 드롭다운 | `[Text Field Group]` + `[Dropdown]` |
| 연결형 드롭다운 | `[Dropdown] Connected` |
| 체크박스 다중 | `[Text Field]` + `[Checkbox Group]` |
| 라디오 택1 | `[Radio Group]` × N |
| 칩 선택 | `[Chip Group] Selection` × N |
| 타일 그리드 | `[Tile Contained Group]` |
| 수량 | `[List Group]` (Stepper) |

**Simple Form**: `[OS Bar] → [Header] left → [Module] [Text Field Group] → [CTA] "다음으로"`

**Verification** (인증): `[OS Bar] → [Header] left → [Module Header] hero → [Text Field] 타이머+재전송 → [Snackbar] + [OS Keyboard]` — CTA 없음, 입력 완료 시 자동 진행.

**Chip Selection Form**: `[OS Bar] → [Header] left+X닫기 → [Chip Group] Selection × N → [CTA] "확인"`

**Completion** (완료): `[OS Bar] → [Header] left → 아이콘(80×80) + [Text Set Title] Large "~완료되었어요" → [Content List Card] Info + 안내 → [CTA] "확인"`

---

## 2. Dashboard 계열

**요금/금액 대시보드**: `[OS Bar] → [Header] left → [Dropdown] 기간 + 큰 금액 + [Tile Group] Icon → [Module Header] sub + 청구서 카드`

**My 홈**: `[OS Bar] → [Header] left "인사말" → [Module Header] hero 브랜드 → 요금 카드 접기/펼치기 + [Card Btn] → [Bottom Navigation]`

**이번달 청구서**: `[OS Bar] → [Header] left → Hero 금액 + [Card] Thumbnail → [Module Header] sub + [Content List Card] Info`

---

## 3. List 계열

**Product List**: `[OS Bar] → [Header] left → [Chip Group] Trigger 필터 → [Text Set Title] xSmall + [Dropdown] 카운트+정렬 → [Product Card] × N + [Button] Module "더보기"`

**Tab + Filter + Content List**: `[OS Bar] → [Header] → [Tab] 1차 → [Chip Group] Filter 2차 → 카운트+정렬 → [Image Card Group] Large`

**Grid Card** (홈 추천): `[OS Bar] → [Header] → [Module Header] main+"더보기" + [Chip Group] Filter + [Image Card Group] Small 2열`

**Categorized List** (약관 등): `[OS Bar] → [Header] → [Tab] → [Module Header] sub + [List Card] 2개↑ → [Module Header] sub + [Card] Thumbnail Box`

**부가서비스 목록**: `[Module Header] main + [List Card] + [Button] Module → [Module Header] hero "더 궁금한..." + [List Group] 네비게이션`

---

## 4. Settings 계열

**Toggle Settings**: `[Module Header] main + [Content Card] Toggle × N`

**Radio Settings**: `[Module Header] hero → [Radio Group] × N → [Footer] → [CTA] "확인"`

---

## 5. Search 계열

**Search View**: `[Header] Search → "최근 검색어" + [Chip Group] Trigger ×삭제 → "인기 검색어" + 2열 랭킹 → [OS Keyboard]`

**Search + List**: `[Module Header] hero + [Search] → [List Group] 텍스트 전용 또는 아코디언`

---

## 6. Detail 계열

**Product Detail** (스크롤+고정): `[뷰포트] 스크롤: 이미지+상품정보+Divider+[Tab]+콘텐츠 / 고정: [Gnb]+[CTA] 2버튼`

**Option Selection**: `[Tab] 주문 → sub + [Card Group] 2열 → sub + colorChips → utility + [Card Group] 2열`

**Checkout Summary**: `sub + [Text Set Body] Large × N → Divider thick(gap52) → sub + 금액(할인핑크, 합계Bold, Divider thin) → sub + [Radio] 세로 → [Footer] → [CTA] "결제하기"`

---

## 7. Overlay 계열

**Bottom Sheet - 선택**: `[Dimmed] + handle + [Text Set Title] + [Segment] + [Tile Contained Group] 3열 + [Button Group] Bottom Sheet`

**Bottom Sheet - 약관 동의**: `[Dimmed] + handle + [Text Set Title] + [Checkbox] strong "모두 동의" + Divider + [Checkbox] × N + [Button Group] 2버튼`

**Dialog - 확인**: `[Dimmed] + dialog(322px) + [Text Set Paragraph] + [Button Group] Dialog`

---

## 8. 특수 화면

**Empty State**: `아이콘(100×100) + [Text Set Title] Large "~이 없어요"`

**Chat Input** (AI검색): `[Header] Dropdown + [Text Set Title] Large 중앙 안내 + [Text Field] + [OS Keyboard]`

---

# 컴포넌트 카탈로그

## Navigation

| 컴포넌트 | variant | 용도 |
|---------|---------|------|
| `[Header]` | align=center | 뒤로가기 + 중앙 타이틀 |
| `[Header]` | align=left | 뒤로가기 + 좌측 타이틀 |
| `[Header] Search` | — | 검색 입력 필드 내장 |
| `[Header] Dropdown` | — | 모드 전환 |
| `[Header] Logo` | — | 홈 |
| `[Tab]` | — | 카테고리 전환 (≠ `[Segment]`: 같은 데이터 뷰 전환) |
| `[Bottom Navigation]` | — | 앱 메인 탭 바 (90px, 홈에서만) |
| `[OS Bar Top Navigation]` | platform=iOS | status bar (54px) |
| `[OS Bar Bottom Navigation]` | platform=iOS | home indicator (34px) |

## Control — 입력

| 컴포넌트 | 용도 |
|---------|------|
| `[Text Field] Text` | 일반 텍스트 |
| `[Text Field] Email` | 이메일 (도메인 드롭다운) |
| `[Text Field] Password` | 비밀번호 (마스킹+토글) |
| `[Text Field] Phone` | 전화번호 |
| `[Text Field] RRN` | 주민등록번호 |
| `[Text Field Group]` | 여러 필드 그룹화 |
| `[Search]` | 검색 (돋보기 아이콘) |

## Control — 선택

| 컴포넌트 | 용도 | 추천 |
|---------|------|------|
| `[Checkbox]` checked/strong | 전체 동의 강조 | — |
| `[Checkbox]` unchecked/base | 개별 항목 | — |
| `[Checkbox Group]` | 다중 체크 2열 | — |
| `[Radio Group]` | 라벨 + 택1 2열 | — |
| `[Radio]` | 단일 라디오 (세로 리스트) | — |
| `[Segment]` | 탭형 토글 | 같은 데이터 뷰 전환 시 |
| `[Dropdown] Trigger` | 단일 드롭다운 | — |
| `[Dropdown] Connected` | 연결형 대분류→소분류 | — |
| `[Chip Group] Trigger` | 드롭다운 호출 칩 | 드롭다운 트리거 칩 |
| `[Chip Group] Filter` | 직접 선택/해제 필터 | 직접 필터 토글 |
| `[Chip Group] Selection` | 폼 내 칩 택1 | 폼 내 칩 선택 |

## Control — 버튼

| 컴포넌트 | 용도 |
|---------|------|
| `[Button Group] CTA` | 페이지 하단 주요 액션 |
| `[CTA]` | CTA + OS Bar Bottom 합친 고정 하단 (121px) |
| `[Button] Page` | 단일 CTA |
| `[Button] Inline` | 행 내 "변경", "상세" |
| `[Button] Module` | 리스트 하단 "더보기" |
| `[Button Group] Card` | 카드 하단 보조 버튼 |
| `[Button Group] Bottom Sheet` | 시트 하단 CTA |
| `[Button Group] Dialog` | 다이얼로그 (취소+확인) |
| `[Text Button]` | 텍스트 링크 액션 |

## Content — 텍스트

| 컴포넌트 | 용도 |
|---------|------|
| `[Module Header]` hero | 큰 안내 타이틀 |
| `[Module Header]` main | 타이틀 + 설명 + 액션 |
| `[Module Header]` sub | 섹션 타이틀 |
| `[Module Header]` utility | 서브 옵션 타이틀 |
| `[Text Set Title]` Large~xSmall | 제목 |
| `[Text Set Body]` Large/Small | 라벨 + 값 행 (반복 시 → `[Content List Card] Info`) |
| `[Text Set Description]` Large/Medium | 라벨 + 인라인 값 |
| `[Text Set Paragraph]` Small | Dialog 본문 |

## Content — 카드

| 컴포넌트 | 용도 | 추천 |
|---------|------|------|
| `[Card]` | 단일 정보 | — |
| `[Card] Thumbnail` | 이미지 + 제목 + 설명 | — |
| `[Card] Thumbnail Box` | 아이콘 + 타이틀 + 설명 + chevron | 1개 아이콘+설명 |
| `[Card Group]` | 선택형 2열 그리드 | 2열 옵션 선택 |
| `[Product Card]` | 상품 (이미지+옵션+가격) | — |
| `[Content List Card] Info` | 라벨+값 세로 리스트 카드 | 라벨+값 반복 |
| `[Content Card] Toggle` | 타이틀 + 토글 | — |
| `[Image Card Group] Small` | 2열 이미지 카드 | 2열 상품 카드 |
| `[Image Card Group] Large` | 배너형 세로 리스트 | 배너형 콘텐츠 |

## Content — 리스트

| 컴포넌트 | 용도 | 추천 |
|---------|------|------|
| `[List Card]` | 아이콘 + 타이틀 + 설명 + chevron | 2개↑ 아이콘+설명 리스트 |
| `[List Group]` | 다용도 (아래 참조) | — |
| `[Footer]` | 안내사항 불릿 | — |

### List Group 용도

| 우측 액션 | 용도 |
|----------|------|
| chevron > | 네비게이션 |
| chevron ∨ | 아코디언 (FAQ) |
| Stepper −/+ | 수량 선택 |
| 없음 | 조회 결과 |
| 썸네일(좌) | 미디어 리스트 |

## Content — 기타

| 컴포넌트 | 용도 |
|---------|------|
| `[Tile Group] Icon` | 아이콘 퀵 메뉴 가로 |
| `[Tile Contained Group]` | 3열 아이콘 그리드 |
| `[Divider]` thick/thin | 구분선 |
| `[Image]` | 상품 이미지 (120/256px) |
| `[Thumbnail]` | 소형 아이콘 (44px) |
| `[Indicator] Counter` | 캐러셀 카운터 |
| `[Indicator] Progress` | 단계 표시 |

## Overlay

| 컴포넌트 | 구조 | 용도 |
|---------|------|------|
| `[Bottom Sheet]` | Dimmed+handle+body+bottom+systemUi | 선택, 동의 |
| `[Dialog]` | Dimmed+dialog(322px)+body+bottom | 확인/취소 |
| `[Menu]` | 팝오버 | 드롭다운 필터 |
| `[Snackbar]` | 하단 토스트 | 피드백 |
| `[Dimmed]` | 배경 딤 | Overlay 뒤 |
| `[OS Keyboard]` | 키보드 (291px) | 입력 화면 |

---

# 아이콘 사용 규칙

## 아이콘 라이브러리

**Core Icon Library (System Icon)**

**라이브러리 키:** `lk-764c2e2f618af735c7f5f8c2ef3009ec2fca260622764d0e0630620f323d0d3eb2d7ac312dd50ce4b612292e20186727c8f236fe9c997afb8a42af35e7ebac1b`

**네이밍 패턴:** `{category}/{name}_{size}_{style}` — 예: `image/receipt_24_line`, `action/schedule_24_line`

## 아이콘 적용 대상

| 컴포넌트 | 아이콘 위치 | 검색 키워드 예시 |
|---------|-----------|--------------|
| `[Tile Group] Icon` | 각 타일 내 | 기능명 (납부, 요금 등) |
| `[List Card]` | 좌측 아이콘 (48×48) | 서비스명 |
| `[Card] Thumbnail Box` | 좌측 아이콘 박스 | 카테고리 |
| `[Tile Contained Group]` | 각 타일 내 | 은행, 인증수단 |
| Header 우측 | 액션 아이콘 | search, share, bell |
| 완료 화면 | 중앙 (80×80) | check, complete |
| Empty State | 중앙 (100×100) | document, search |

## 아이콘 검색 및 교체

```js
// 검색
search_design_system({
  query: "receipt 24 line",
  fileKey: "...",
  includeLibraryKeys: ["lk-764c2e2f..."]
})

// 교체
const icon = await figma.importComponentByKeyAsync("6fdd19e4...");
const placeholder = tileItem.findOne(n => n.name === 'line' && n.type === 'INSTANCE');
placeholder.swapComponent(icon);
```

## 자주 사용하는 아이콘

| 아이콘 | componentKey | 용도 |
|-------|-------------|------|
| `image/receipt_24_line` | `6fdd19e4...` | 납부내역, 청구서 |
| `action/schedule_24_line` | `2004fe9d...` | 실시간 요금, 시간 |
| `action/search_list_24_line` | `bf1a818f...` | 검색 |
| `social/ios_share_24_line` | `cf9824bd...` | 공유 |
| `social/notification_on_24_line` | `7fdcde3c...` | 알림 |

## 주의사항

- placeholder 아이콘을 그대로 두지 않고 반드시 실제 의미에 맞는 아이콘으로 교체
- 아이콘 교체 후 vector fill을 `--uds-color-icon-base-primary` (#1A1A1A)로 설정
- 시스템 아이콘(`chevronRight-small-line` 등)은 그대로 사용
- 아이콘 색상/사이즈 토큰은 [토큰 퀵 레퍼런스](#토큰-퀵-레퍼런스)의 아이콘/Icon Size 참조

---

# 토큰 퀵 레퍼런스

> 화면 생성 시 핵심 토큰 quick reference. 상세는 uds-foundation 참조.

## Color

### 배경/컨테이너

| 용도 | 토큰 | Light |
|-----|------|-------|
| 최상위 프레임 (밝은) | `--uds-color-frame-base-low` | #FCFCFC |
| 최상위 프레임 (강조) | `--uds-color-frame-base-high` | #F2F2F2 |
| 카드/Quick Menu 배경 | `--uds-color-background-base-low` | #FCFCFC |
| 강조 배경 | `--uds-color-background-base-high` | #F2F2F2 |
| 기본 컨테이너 | `--uds-color-container-base-low` | #FCFCFC |
| 강조 컨테이너 | `--uds-color-container-base-high` | #F2F2F2 |
| 브랜드 CTA | `--uds-color-container-brand-primary` | #FA2993 |
| 브랜드 강조 | `--uds-color-container-brand-primary-high` | #E10975 |
| 딤 배경 | `--uds-color-dimmed` | rgba(26,26,26,0.64) |

### 텍스트

| 용도 | 토큰 | Light |
|-----|------|-------|
| 기본 | `--uds-color-text-base-primary` | #1A1A1A |
| 보조 | `--uds-color-text-base-secondary` | #474747 |
| 3차 | `--uds-color-text-base-tertiary` | #696969 |
| 브랜드/할인 | `--uds-color-text-brand-primary` | #FA2993 |
| 흰색 고정 | `--uds-color-text-base-white` | #FFFFFF |

### 아이콘

| 용도 | 토큰 | Light |
|-----|------|-------|
| **기본** | `--uds-color-icon-base-primary` | #1A1A1A |
| 보조 | `--uds-color-icon-base-secondary` | #747474 |
| 브랜드 | `--uds-color-icon-brand-primary` | #FA2993 |

### 보더

| 용도 | 토큰 | Light |
|-----|------|-------|
| 약한 | `--uds-color-border-base-higher` | #EBEBEB |
| 중간 | `--uds-color-border-base-high` | #BDBDBD |
| 강한 | `--uds-color-border-base-low` | #1A1A1A |

## Typography

| 카테고리 | Size | Token | 값 | LH | Weight |
|---------|------|-------|---|-----|--------|
| Display | large | `--uds-display-large` | 36px | 1.3x | 700 |
| Display | medium | `--uds-display-medium` | 28px | 1.3x | 700 |
| Title | large | `--uds-title-large` | 24px | 1.3x | 700 |
| Title | medium | `--uds-title-medium` | 20px | 1.3x | 700 |
| Title | small | `--uds-title-small` | 18px | 1.3x | 700 |
| Title | xSmall | `--uds-title-x-small` | 16px | 1.3x | 700 |
| Body | large | `--uds-body-large` | 18px | 1.5x | 500 |
| Body | medium | `--uds-body-medium` | 16px | 1.5x | 500 |
| Body | small | `--uds-body-small` | 14px | 1.5x | 500 |
| Label | xLarge | `--uds-label-x-large` | 18px | auto | 500 |
| Label | large | `--uds-label-large` | 16px | auto | 500 |
| Label | medium | `--uds-label-medium` | 14px | auto | 500 |
| Label | small | `--uds-label-small` | 12px | auto | 500 |

Font: **Pretendard** (`--uds-font-family-sans`)

## Spacing

### 최상위 프레임

| 속성 | 토큰 | 값 |
|-----|------|---|
| 너비 | — | 402px (고정) |
| 높이 | — | HUG (Auto) |
| 모듈 스택 gap | `--uds-spacing-gap-none` | 0px |
| CTA 위 spacer | `--uds-spacing-layout-y-40` | 40px (FIXED) |

### Layout

| 토큰 | 값 | 용도 |
|-----|---|------|
| `--uds-spacing-layout-x-20` | 20px | 모듈 좌우 마진 |
| `--uds-spacing-layout-y-40` | 40px | 첫 모듈 상단 / CTA 위 최소 여백 |
| `--uds-spacing-layout-y-64` | 64px | 모듈 간 기본 |
| `--uds-spacing-layout-y-80` | 80px | 최대 블록 간격 |

### Gap

| 토큰 | 값 | 용도 |
|-----|---|------|
| `gap-none` | 0px | 모듈 스택 |
| `gap-20` | 20px | Module Header ↔ Contents |
| `gap-24` | 24px | Module Header ↔ Contents (넓은) |
| `gap-0` | 0px | Text Set Body 행 반복 |
| `gap-2` | 2px | Checkbox/Radio 밀집 |
| `gap-4` | 4px | 버튼 내 아이콘+텍스트 |
| `gap-6` | 6px | 텍스트 블록 사이 |
| `gap-8` | 8px | 버튼 그룹, 칩 그룹 |
| `gap-12` | 12px | Text Field 사이 |
| `gap-16` | 16px | Card 사이 |

## Radius

| 토큰 | 값 | 적용 |
|-----|---|------|
| `--uds-radius-small` | 4px | 버튼, 입력 필드 |
| `--uds-radius-medium` | 8px | 카드, Dialog |
| `--uds-radius-large` | 12px | BottomSheet (상단만) |
| `--uds-radius-full` | 9999px | 칩, 태그, Segment |

## Shadow Level

| Level | 컴포넌트 |
|-------|---------|
| 1 | Menu, Tooltip |
| 2 | Header, Bottom Navigation |
| 3 | Dialog, BottomSheet, Snackbar |

## 상태 & 상호작용

### CTA 버튼 상태

| 상태 | 토큰 |
|-----|------|
| 비활성 | `--uds-color-status-container-disabled` |
| 활성 | `--uds-color-container-brand-primary` |

### 유효성 검증

| 상태 | 보더 | 텍스트/아이콘 |
|-----|------|------------|
| 성공 | `status-border-positive` | 초록 |
| 에러 | `status-border-negative` | 빨간 |

### 값 강조 규칙

| 표현 | 토큰 |
|-----|------|
| 할인 금액 | `text-brand-primary` (핑크) |
| 미납/에러 | `status-text-negative` (빨간) |
| 총 합계 | `font-weight: strong` |
| 납부 예정 | `text-brand-primary` |

### State Layer (Pressed)

| 배경 | 오버레이 |
|-----|---------|
| 밝은 배경 | `alpha-black 16%` |
| 어두운 배경 | `alpha-white 16%` |

### Disabled

| 대상 | 토큰 |
|-----|------|
| 컨테이너 | `status-container-disabled` |
| 텍스트 | `status-text-disabled` |
| 보더 | `status-border-disabled` |
