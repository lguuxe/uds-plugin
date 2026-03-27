FROM oven/bun:1 AS base
WORKDIR /app

COPY app/package.json app/bun.lock* ./
RUN bun install --frozen-lockfile

COPY app/ .
RUN bun run build

EXPOSE 3000
CMD ["bun", "start"]
