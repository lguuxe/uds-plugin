import type { SkillRepository } from './types';

export const repositories: SkillRepository[] = [
  {
    id: 'github:hjmolla-uds-plugin',
    provider: 'github',
    owner: 'hjmolla',
    repo: 'uds-plugin',
    branch: 'main',
    displayName: 'UDS Design System Plugin',
    description:
      'UDS(U+ Design System) 전용 Claude Code 플러그인. Figma MCP 연동 + UDS 디자인 규칙 + 전용 에이전트.',
  },
];
