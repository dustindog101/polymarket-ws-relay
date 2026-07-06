FROM oven/bun:1

WORKDIR /app
COPY package.json bun.lock ./
RUN bun install --production

COPY index.ts .

ENV PORT=3003
ENV POLY_WS_URL=wss://ws-subscriptions-clob.polymarket.com/ws/market

EXPOSE 3003

CMD ["bun", "index.ts"]
