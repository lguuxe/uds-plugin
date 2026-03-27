---
description: >
  UDS 디자인 토큰 전체 레퍼런스 (00~08). 토큰 상세 조회, 컴포넌트 네이밍,
  코드 작성 시 자동 참조. 화면 생성 시 빠른 참조는 uds-screen-gen 스킬의
  13-gen-tokens를 먼저 보고, 상세가 필요할 때만 이 스킬을 참조한다.
---

# UDS Foundation Index

| 섹션 | 내용 | 빠른 이동 |
|------|------|---------|
| [Token Architecture](#token-architecture) | 3계층 구조, 네이밍, 테마 전환 | 00-overview |
| [Color](#color-token-guide) | Brand/Base/Status, Light/Dark 전체 | 01-color |
| [Typography](#typography-token-guide) | Pretendard, Size Scale, Easy Mode | 02-typography |
| [Layout](#layout-token-guide) | Grid 402px, Icon Size, Border Width | 03-layout |
| [Spacing](#spacing-token-guide) | layout/component/gap 전체 토큰 | 04-spacing |
| [Shadow](#shadow-token-guide) | level 1/2/3 컴포넌트 매핑 | 05-shadow |
| [Radius](#radius-token-guide) | none/small/medium/large/full | 06-radius |
| [State & Status](#state--status-token-guide) | State Layer, Status 토큰 전체 | 07-state-status |
| [Component Naming](#uds-component-naming) | 네이밍 공식, 파일 구조, 토큰 사용 | 08-naming |

> **화면 생성 중이라면**: `uds-screen-gen` 스킬의 `13-gen-tokens`가 핵심 토큰 quick reference. 상세 값이 필요할 때만 아래 섹션 참조.

---

# Token Architecture

## 3계층 구조

```
Primitive (원시 값)
  └─ Semantic (의미 부여)
       └─ Component (컴포넌트 적용)
```

### Primitive Token

| 파일 | 토큰 수 | CSS 셀렉터 | 설명 |
|-----|---------|----------|------|
| `primitive.css` | 197 | `:root` | 컬러 팔레트 (alpha, 9색 스케일) |
| `primitive-typography.css` | 11 | `:root` | 타이포 스케일, fontFamily, fontWeight |
| `primitive-spacing.css` | 46 | `:root` | spacing, gap, width, radius |
| `primitive-icon-size.css` | 5 | `:root` | 아이콘 사이즈 |

### Semantic Token

| 파일 | 토큰 수 | CSS 셀렉터 | 설명 |
|-----|---------|----------|------|
| `theme-light.css` | 92 | `[data-theme="light"]` | Light 테마 시맨틱 컬러 |
| `theme-dark.css` | 92 | `[data-theme="dark"]` | Dark 테마 시맨틱 컬러 |
| `typography.css` | 16 | `:root` | 시맨틱 타이포그래피 (base) |
| `typography-easy.css` | 16 | `[data-typo="easy"]` | 접근성 타이포그래피 |

## Naming Convention

```
--uds-{category}-{role}-{variant}
```

### Semantic Color 네이밍 패턴

```
--uds-color-{role}-{variant}-{modifier}

role:     background | container | text | icon | border | status | state
variant:  base | brand | ...
modifier: primary | secondary | low | high | ...
```

## 테마 전환

```html
<html data-theme="light">
<html data-theme="dark">
```

```tsx
import { useTheme } from './theme/ThemeProvider';
const { theme, toggleTheme } = useTheme();
```

## 빌드

```bash
npm run tokens    # Figma JSON → CSS Custom Properties 변환
npm run dev       # 개발 서버 + 토큰 시각화
```

---

# Color Token Guide

```
Color
 ├─ Brand ─── U+ ONE (Primary/Secondary), Brand A
 ├─ Base ──── Primary / Secondary / Tertiary / Quaternary
 └─ Status ── Positive / Negative / Warning / Informative
```

```
Scale          Usage
 ├─ Low         ├─ Frame / Background / Container
 ├─ High        ├─ Border / Text / Icon
 └─ Higher
```

## Naming

```
--uds-color-{usage}-{type}-{variant}
usage: background | container | text | icon | border | frame
type:  base | brand | status
```

## Brand Color (U+ ONE = Magenta)

| Token | Light | 용도 |
|-------|-------|-----|
| `--uds-color-container-brand-primary-low` | `#FEF1F7` | 브랜드 배경 (약한) |
| `--uds-color-container-brand-primary` | `#FA2993` | 브랜드 메인 컨테이너 |
| `--uds-color-container-brand-primary-high` | `#E10975` | 브랜드 강조 컨테이너 |
| `--uds-color-container-brand-secondary` | `#1A1A1A` | 보조 브랜드 컨테이너 |
| `--uds-color-text-brand-primary` | `#FA2993` | 브랜드 텍스트 |
| `--uds-color-text-brand-primary-high` | `#E10975` | 브랜드 강조 텍스트 |
| `--uds-color-text-brand-primary-higher` | `#D5076E` | 브랜드 최강조 텍스트 |
| `--uds-color-icon-brand-primary` | `#FA2993` | 브랜드 아이콘 |
| `--uds-color-border-brand-primary` | `#FA2993` | 브랜드 보더 |

## Base Color

### Scale / Level 정의

| Scale | 설명 |
|-------|------|
| **low** | 기준 컬러보다 명도가 낮은 컬러 |
| **high** | 기준 컬러보다 명도가 높은 컬러 |
| **higher** | high보다 더 높은 단계 |
| **highest** | 가장 높은 단계 |

> level1~3: bottomSheet→dialog 순서로 Dark 모드에서 밝기 증가. Light에서는 동일 값이므로, Dark 모드 중첩 레이어 구분용.

**Inverse**: 배경 테마에 따라 기본 색상과 반대의 표현이 필요한 경우 사용.

### Background Token

| Token | Light | Dark | 용도 |
|-------|-------|------|-----|
| `--uds-color-background-base-low` | `#FCFCFC` | `#0A0A0A` | 기본 배경 |
| `--uds-color-background-base-high` | `#F2F2F2` | `#1F1F1F` | 강조 배경 |

> level 변형: `background-base-low-level1` (bottomSheet, Dark:#1F1F1F), `level2` (중첩, Dark:#262626), `level3` (dialog, Dark:#303030), `background-base-high-level1` (강조 레이어, Dark:#1F1F1F)

### Container Token

| Token | Light | Dark | 용도 |
|-------|-------|------|-----|
| `--uds-color-container-base-low` | `#FCFCFC` | `#0A0A0A` | 기본 컨테이너 |
| `--uds-color-container-base-high` | `#F2F2F2` | `#1F1F1F` | 강조 컨테이너 |
| `--uds-color-container-base-higher` | `#E0E0E0` | `#262626` | 더 강한 컨테이너 |
| `--uds-color-container-base-inverse-black` | `#1A1A1A` | `#FAFAFA` | 반전 (검정) |
| `--uds-color-container-base-inverse-white` | `#FFFFFF` | `#050505` | 반전 (흰색) |
| `--uds-color-container-base-white` | `#FFFFFF` | `#FFFFFF` | 고정 흰색 |
| `--uds-color-container-base-black` | `#1A1A1A` | `#303030` | snackbar 등 |

> level 변형: `container-base-low-level1` (Dark:#303030), `container-base-high-level1` (Dark:#303030), `container-base-high-level2` (Dark:#474747)

### Text Token

| Token | Light | Dark | 용도 |
|-------|-------|------|-----|
| `--uds-color-text-base-primary` | `#1A1A1A` | `#FAFAFA` | 기본 텍스트 |
| `--uds-color-text-base-secondary` | `#474747` | `#C4C4C4` | 보조 텍스트 |
| `--uds-color-text-base-tertiary` | `#696969` | `#969696` | 3차 텍스트 |
| `--uds-color-text-base-quaternary` | `#747474` | `#747474` | 4차 텍스트 |
| `--uds-color-text-base-white` | `#FFFFFF` | `#FFFFFF` | 고정 흰색 텍스트 |
| `--uds-color-text-base-black` | `#1A1A1A` | `#1A1A1A` | 고정 검정 텍스트 |
| `--uds-color-text-base-inverse-white` | `#FFFFFF` | `#050505` | 반전 텍스트 |

### Icon Token

| Token | Light | Dark | 용도 |
|-------|-------|------|-----|
| `--uds-color-icon-base-primary` | `#1A1A1A` | `#FAFAFA` | 기본 아이콘 |
| `--uds-color-icon-base-secondary` | `#747474` | `#969696` | 보조 아이콘 |
| `--uds-color-icon-base-tertiary` | `#969696` | `#747474` | 3차 아이콘 |
| `--uds-color-icon-base-inverse-white` | `#FFFFFF` | `#050505` | 반전 아이콘 |
| `--uds-color-icon-base-white` | `#FFFFFF` | `#FFFFFF` | 고정 흰색 |
| `--uds-color-icon-base-black` | `#1A1A1A` | `#1A1A1A` | 고정 검정 |

### Border Token

| Token | Light | Dark | 용도 |
|-------|-------|------|-----|
| `--uds-color-border-base-low` | `#1A1A1A` | `#FAFAFA` | 강한 보더 |
| `--uds-color-border-base-low-level1` | `#1A1A1A` | `#C4C4C4` | 강한 보더 레이어1 |
| `--uds-color-border-base-high` | `#BDBDBD` | `#474747` | 중간 보더 |
| `--uds-color-border-base-higher` | `#EBEBEB` | `#303030` | 약한 보더 |
| `--uds-color-border-base-higher-level1` | `#EBEBEB` | `#474747` | 약한 보더 레이어1 |
| `--uds-color-border-base-highest` | `#F2F2F2` | `#1F1F1F` | 가장 약한 보더 |
| `--uds-color-border-base-inverse-white` | `#FFFFFF` | `#050505` | 반전 보더 |

### Frame Token

| Token | Light | Dark |
|-------|-------|------|
| `--uds-color-frame-base-high` | `#F2F2F2` | `#0A0A0A` |
| `--uds-color-frame-base-low` | `#FCFCFC` | `#0A0A0A` |

> OS-specific: `--uds-os-aos-container-primary` (L:#FFFFFF/D:#303030), `aos-container-secondary` (L:#D1D1D1/D:#474747), `aos-background-primary` (L:#E6E6E6/D:#1F1F1F), `ios-container-primary` (L:#FFFFFF/D:#303030), `ios-container-secondary` (L:#ABB0BC/D:#636366), `ios-background-primary` (L:#D2D3D8/D:#1C1C1E)

### Dimmed

| Token | Light | Dark |
|-------|-------|------|
| `--uds-color-dimmed` | `rgba(26,26,26, 0.64)` | `rgba(26,26,26, 0.8)` |

### 사용 원칙

1. **컴포넌트에서는 Semantic Token만 사용** — Primitive 직접 사용 금지
2. **역할에 맞는 토큰 선택** — 텍스트→`text-*`, 배경→`background-*`
3. **Scale로 위계 표현** — `primary` > `secondary` > `tertiary`
4. **Level로 레이어 구분** — 중첩 UI에서 `level1`, `level2`, `level3`
5. **frame vs background**: 최상위 레이어(화면명)→`color-frame`, 화면 내부 카드/영역→`color-background`

---

# Typography Token Guide

## Font Family

```css
--uds-font-family-sans: pretendard;
font-family: var(--uds-font-family-sans), Pretendard, system-ui, sans-serif;
```

## Weight

| Token | 값 | CSS | 용도 |
|-------|---|-----|-----|
| `--uds-font-weight-strong` | bold | `700` | 제목, 강조 텍스트 |
| `--uds-font-weight-base` | medium | `500` | 본문, 기본 텍스트 |

## Line Height

| 카테고리 | Line Height | 이유 |
|--------|------------|------|
| Display, Title | **1.3x (130%)** | 짧은 텍스트, 타이트한 리듬감 |
| Body | **1.5x (150%)** | 여러 줄 본문, 가독성 |
| Label | **auto** | 버튼/칩/탭 내부, 수직 안정 정렬 |

## Size Scale

### Semantic Size (Base Mode)

| Category | Size | Token | 값 | Line Height |
|----------|------|-------|---|-------------|
| **Display** | large | `--uds-display-large` | 36px | 1.3x |
| | medium | `--uds-display-medium` | 28px | 1.3x |
| **Title** | large | `--uds-title-large` | 24px | 1.3x |
| | medium | `--uds-title-medium` | 20px | 1.3x |
| | small | `--uds-title-small` | 18px | 1.3x |
| | xSmall | `--uds-title-x-small` | 16px | 1.3x |
| **Body** | large | `--uds-body-large` | 18px | 1.5x |
| | medium | `--uds-body-medium` | 16px | 1.5x |
| | small | `--uds-body-small` | 14px | 1.5x |
| **Label** | xLarge | `--uds-label-x-large` | 18px | auto |
| | large | `--uds-label-large` | 16px | auto |
| | medium | `--uds-label-medium` | 14px | auto |
| | small | `--uds-label-small` | 12px | auto |

### Easy Mode

Easy Mode: Display +4px, Title large/medium +4px, 나머지 Title/Body/Label +2px. `[data-typo="easy"]` 셀렉터로 활성화.

## 사용 원칙

- 페이지 제목 → `display`, 섹션 제목 → `title`, 본문 → `body`, 버튼/칩/탭 → `label`
- 중요도: large > medium > small
- 강조 → `strong(700)`, 기본 → `base(500)`

---

# Layout Token Guide

## Layout Grid

| 속성 | 값 |
|-----|---|
| **Base Width** | 402px |
| **Min Width** | 360px |
| **Margin** | 20px (`--uds-spacing-layout-x-20`) |

## Column Grid

```
4-Column: │ 20px │ col │ gutter │ col │ gutter │ col │ gutter │ col │ 20px │
3-Column: │ 20px │ col │ N-gutter │ col │ N-gutter │ col │ 20px │
```

## Width (보더 굵기)

| Token | 값 | 용도 |
|-------|---|------|
| `--uds-width-1` | 1px | 기본 보더 |
| `--uds-width-2` | 2px | 강조 보더 |

## Icon Size

| Token | 값 | 용도 |
|-------|---|------|
| `--uds-icon-16` | 16px | 소형 아이콘 |
| `--uds-icon-20` | 20px | 기본 인라인 아이콘 |
| `--uds-icon-24` | 24px | 기본 아이콘 |
| `--uds-icon-32` | 32px | 중형 아이콘 |
| `--uds-icon-40` | 40px | 대형 아이콘 |

---

# Spacing Token Guide

```
Spacing
 ├─ spacing-layout ────── 화면 바깥 여백 (패딩)
 ├─ spacing-component ─── 컴포넌트 내부 여백 (패딩)
 └─ spacing-gap ────────── 요소 간 간격 (gap)
```

## Screen Structure

```
[Header]
[Module 1]  ← paddingTop: layout-y-40 (첫 모듈)
[Module 2]  ← paddingTop: layout-y-64 (이후 모듈)
[Module N]  ← gap-none (모듈 간 gap 항상 0)
[CTA]       ← spacer Fixed 40px 위에
```

## Token Tables

### Layout X

| Token | 값 | 용도 |
|-------|---|------|
| `--uds-spacing-layout-x-none` | 0px | — |
| `--uds-spacing-layout-x-16` | 16px | 좁은 마진 |
| `--uds-spacing-layout-x-20` | 20px | 기본 화면 마진 |

### Layout Y

| Token | 값 | 용도 |
|-------|---|------|
| `--uds-spacing-layout-y-none` | 0px | — |
| `--uds-spacing-layout-y-16` | 16px | 좁은 섹션 간격 |
| `--uds-spacing-layout-y-20` | 20px | 기본 섹션 간격 |
| `--uds-spacing-layout-y-24` | 24px | 넓은 섹션 간격 |
| `--uds-spacing-layout-y-40` | 40px | 첫 모듈 상단 / CTA 위 spacer |
| `--uds-spacing-layout-y-64` | 64px | 모듈 간 기본 구분 |
| `--uds-spacing-layout-y-80` | 80px | 최대 블록 간격 |

### Component Y

| Token | 값 | 용도 |
|-------|---|------|
| `--uds-spacing-component-y-none` | 0px | — |
| `--uds-spacing-component-y-4` | 4px | 세그먼트, 태그 |
| `--uds-spacing-component-y-6` | 6px | 헤더 |
| `--uds-spacing-component-y-8` | 8px | 버튼, 체크박스, 칩, 라디오, 드롭다운 |
| `--uds-spacing-component-y-10` | 10px | 버튼, 세그먼트, 라디오, 체크, 서치, 칩 |
| `--uds-spacing-component-y-14` | 14px | 버튼, 드롭다운, 서치, 텍스트 |
| `--uds-spacing-component-y-16` | 16px | 버튼, 드롭다운, 서치, 텍스트 |
| `--uds-spacing-component-y-20` | 20px | 카드 |
| `--uds-spacing-component-y-24` | 24px | 박스, 카드 |
| `--uds-spacing-component-y-28` | 28px | 카드 |

### Component X

| Token | 값 | 용도 |
|-------|---|------|
| `--uds-spacing-component-x-none` | 0px | — |
| `--uds-spacing-component-x-4` | 4px | 세그먼트, 아이콘레이블 |
| `--uds-spacing-component-x-8` | 8px | 태그 |
| `--uds-spacing-component-x-10` | 10px | 드롭다운 |
| `--uds-spacing-component-x-12` | 12px | 칩, 서치, 탭아이템, 드롭다운 |
| `--uds-spacing-component-x-16` | 16px | 칩, 세그먼트, 드롭다운, 서치, 텍스트 |
| `--uds-spacing-component-x-20` | 20px | 버튼, 탭 |

### Gap

| Token | 값 | 용도 |
|-------|---|------|
| `--uds-spacing-gap-none` | 0px | 모듈 간 정렬 |
| `--uds-spacing-gap-2` | 2px | 라디오, 체크박스, 아이콘레이블 |
| `--uds-spacing-gap-4` | 4px | 버튼, 칩, 태그, 서포트텍스트 |
| `--uds-spacing-gap-6` | 6px | 텍스트 사이 |
| `--uds-spacing-gap-8` | 8px | 버튼그룹, 칩그룹, 서치, 인디케이터 |
| `--uds-spacing-gap-10` | 10px | 버튼그룹, 칩그룹, 텍스트 |
| `--uds-spacing-gap-12` | 12px | 텍스트필드 사이값 |
| `--uds-spacing-gap-16` | 16px | 아이콘 겹침 |
| `--uds-spacing-gap-20` | 20px | 모듈헤더 |
| `--uds-spacing-gap-24` | 24px | 모듈헤더 |
| `--uds-spacing-gap-32` | 32px | 모듈헤더 |
| `--uds-spacing-gap-40` | 40px | 모듈헤더 |

## 사용 원칙

1. **Layout Spacing**: 화면 마진, 모듈 간 섹션 구분 (패딩)
2. **Component Spacing**: 컴포넌트 내부 패딩 (X/Y 축 구분)
3. **Gap**: 콘텐츠 영역 내부 요소 간 간격 (패딩/마진 아님)
4. **모듈 스택**: 모듈 간 `gap-none`, 모듈 상단에 `layout-y`로 여백 제어
5. **방향**: 가로→`-x-*`, 세로→`-y-*`

---

# Shadow Token Guide

## Scale

| Level | 컴포넌트 | z-index |
|-------|---------|---------|
| **level 1** | Menu, Tooltip | 낮음 |
| **level 2** | Header, Bottom Navigation | 중간 |
| **level 3** | Dialog, BottomSheet, Snackbar | 높음 |

> Shadow level은 Color 토큰 `level1/2/3`과 연동. 예: `--uds-color-background-base-low-level1` → bottomSheet 배경

## 사용 원칙

1. 컴포넌트는 지정된 shadow level만 사용
2. 동일 레벨 요소끼리는 동시에 노출되지 않도록 설계
3. Shadow level에 맞는 배경색 level 토큰 함께 사용

---

# Radius Token Guide

## Scale

| Token | 값 | 적용 컴포넌트 |
|-------|---|-------------|
| `--uds-radius-none` | 0px | — |
| `--uds-radius-small` | 4px | Button, Text Field, Textarea |
| `--uds-radius-medium` | 8px | Card, Dialog |
| `--uds-radius-large` | 12px | BottomSheet (상단만) |
| `--uds-radius-full` | 9999px | 세그먼트, 칩, 태그 |

## 사용 원칙

1. **크기 비례**: 요소가 클수록 높은 단계 (small→medium→large)
2. **일관성**: 함께 배치되는 동일 크기 요소는 같은 radius
3. **역할 기반**: 입력→small, 카드→medium, 시트→large

---

# State & Status Token Guide

## State vs Status

```
State (인터랙션)        Status (정보 전달)
 ├─ Default              ├─ Positive
 ├─ Pressed              ├─ Negative
 └─ Focused              ├─ Warning
                         ├─ Informative
                         ├─ Disabled
                         └─ Selected
```

## State Layer

```
┌─────────────────┐
│   State Layer   │  ← 반투명 오버레이
├─────────────────┤
│   text          │
├─────────────────┤
│   container     │
└─────────────────┘
```

| 상태 | 컬러 | 강도 | Token |
|-----|------|------|-------|
| pressed | alpha-black | 16% | `--uds-color-state-state-layer-pressed-inverse-black` |
| pressed | alpha-white | 16% | `--uds-color-state-state-layer-pressed-white` |

- 밝은 배경 → `alpha-black 16%`
- 어두운 배경 → `alpha-white 16%`

| Token | Light | 용도 |
|-------|-------|------|
| `--uds-color-state-focused` | `#1A1A1A` | 포커스 보더 |

## Status Token Tables

| Status | Container (L/D) | Border (L/D) | Icon (L/D) | Text (L/D) |
|--------|-----------------|--------------|------------|------------|
| **selected** | `bw-light-black` / `neutralGray-dark-800` | `bw-light-black` / `bw-white` | `bw-light-black` / `bw-white` | `bw-light-black` / `bw-white` |
| **disabled** | `neutralGray-light-100` / `neutralGray-dark-200` | `alpha-black 16%` / `alpha-white 24%` | `neutralGray-light-100` / `neutralGray-dark-200` | `alpha-black 16%` / `alpha-white 16%` |
| **positive** | `green-light-10` / `green-dark-50` | `green-light-500` / `green-dark-500` | `green-light-500` / `green-dark-500` | `green-light-600` / `green-dark-400` |
| **negative** | `red-light-10` / `red-dark-50` | `red-light-400` / `red-dark-500` | `red-light-400` / `red-dark-500` | `red-light-500` / `red-dark-600` |
| **informative** | `blue-light-10` / `blue-dark-50` | `blue-light-300` / `blue-dark-600` | `blue-light-300` / `blue-dark-600` | `blue-light-500` / `blue-dark-300` |
| **warning** | — | — | `yellow-light-400` / `yellow-dark-400` | — |

> 추가 Icon 변형: `disabled-inverseBlack` (alpha-black 16%/alpha-white 16%), `disabled-white` (alpha-white 64%/40%), `disabled-inverseWhite` (alpha-white 64%/alpha-black 40%), `positive-low` (green-light-300/green-dark-500), `negative-low` (red-light-300/red-dark-600), `informative-low` (blue-light-200/blue-dark-600)
> 추가 Text 변형: `disabled-inverseWhite` (alpha-white 40%/alpha-black 40%)

## 사용 원칙

1. **State는 인터랙션** — 사용자 행동(누름, 포커스)에 반응
2. **Status는 정보 전달** — 성공/오류/경고 등 시스템 상태
3. **State Layer 컬러** — 밝은 배경→alpha-black, 어두운→alpha-white
4. **Status 일관성** — 오류=negative, 성공=positive 항상 동일
5. **Disabled** — container + text 모두 disabled 토큰 적용

---

# UDS Component Naming

> 컴포넌트, Element, 화면을 만들 때 이 파일을 참조하세요.

## 이름 짓기

| 공식 | 언제 | 만드는 법 | 결과 |
|------|------|----------|------|
| `{컴포넌트명}` | 새 컴포넌트를 처음 만들 때 | PascalCase 단일 이름 | `Tooltip` |
| `{컴포넌트명}Group` | 같은 컴포넌트를 여러 개 묶을 때 | 기존 이름 + Group | `TooltipGroup` |
| `{형태}{컴포넌트명}` | 기존 컴포넌트의 형태를 바꿀 때 | 형태 + 기존 이름 | `IconButton`, `ListCard` |
| `{위치}{컴포넌트명}` | 화면 내 고정 위치가 있을 때 | 위치 + 기존 이름 | `BottomSheet` |

Element는 `{역할}` 하나로 PascalCase.

## 어디에 넣을지

### Component → 4가지 중 택 1

| 이 질문에 "예"이면 | 여기에 넣으세요 |
|---|---|
| 사용자가 값을 입력하거나 액션을 실행하는가? | `components/control/` |
| 화면 간 이동을 담당하는가? | `components/navigation/` |
| 정보를 표시·나열하는가? | `components/content/` |
| 기존 화면 위에 떠서 표시되는가? | `components/overlay/` |

### Element → 4가지 중 택 1

| 이 질문에 "예"이면 | 여기에 넣으세요 |
|---|---|
| 컴포넌트의 상태를 시각적으로 표시하는가? | `elements/state/` |
| 이미지·영상 등 시각 콘텐츠인가? | `elements/visual/` |
| 여러 텍스트를 조합한 블록인가? | `elements/text/` |
| 레이아웃 구조·구분을 담당하는가? | `elements/structural/` |

## 파일 구조

```
src/uds/components/{카테고리}/
├── {Name}.tsx
├── {Name}.tokens.ts
└── index.ts  ← export { Name } from "./{Name}"

src/uds/elements/{카테고리}/
├── {Name}.tsx
└── index.ts
```

## 케이스 규칙

| 대상 | 케이스 |
|------|--------|
| 컴포넌트·Element 이름 | PascalCase |
| 폴더 | kebab-case |
| 파일명 | PascalCase |
| Export | Named Export만 |

## 토큰 선택 공식

```
--uds-{속성}-{대상}-{용도}-{변형}
```

| 말하면 | 토큰 |
|--------|------|
| "브랜드 텍스트 색상" | `--uds-color-text-brand-primary` |
| "에러 테두리 색상" | `--uds-color-status-border-negative` |
| "경고 아이콘 색상" | `--uds-color-status-icon-warning` |
| "컴포넌트 세로 간격 8" | `--uds-spacing-component-y-8` |

## 절대 하지 않는 것

- 색상 하드코딩 (`#E5004F`) → Semantic 토큰 사용
- Primitive 토큰 직접 참조 → Semantic만 사용
- 다크 모드 별도 처리 → `[data-theme]`이 자동 전환

## 현재 Component 및 Element 목록

> 상세 용도 및 variant는 `uds-screen-gen` 스킬의 컴포넌트 카탈로그 참조.

| 카테고리 | 목록 |
|---------|------|
| control/ | Button, CTA, Checkbox, Radio, Toggle, TextField, Textarea, Dropdown, Search, Segment, Stepper, ButtonGroup, CheckboxGroup, RadioGroup, TextFieldGroup, ChipGroup, TextButton |
| navigation/ | Header, Tab, BottomNavigation |
| content/ | Card, List, Footer, CardGroup, ListGroup, TileGroup, ListCard, ImageCardGroup |
| overlay/ | Dialog, Menu, Snackbar, BottomSheet |
| elements/state/ | StateLayer, Dimmed, Badge, Indicator |
| elements/visual/ | Image, Video, Thumbnail, ThumbnailBox, Gradient |
| elements/text/ | ModuleHeader, FieldTextSet, TextSet |
| elements/structural/ | Control, Divider |
