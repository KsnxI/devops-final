FROM node:20-alpine

WORKDIR /app

# 1. Сначала только манифесты зависимостей: этот слой кэшируется,
#    пока не изменятся package.json / package-lock.json
COPY package*.json ./
RUN npm ci --omit=dev

# 2. Исходный код копируем после: он меняется чаще всего,
#    и пересобираться будет только этот слой
COPY src ./src

ENV PORT=3000
EXPOSE 3000

USER node

CMD ["node", "src/server.js"]
