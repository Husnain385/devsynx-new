FROM node:22-bookworm-slim

RUN apt-get update && apt-get install -y --no-install-recommends \
    python3 \
    ca-certificates \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY backend/package*.json ./backend/
RUN cd backend && npm ci --omit=dev

COPY backend ./backend
COPY client ./client

ENV NODE_ENV=production
ENV PORT=5000
ENV PYTHON_EXECUTABLE=python3

EXPOSE 5000

CMD ["npm", "start", "--prefix", "backend"]
