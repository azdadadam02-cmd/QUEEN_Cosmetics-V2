FROM node:22-alpine

WORKDIR /app
COPY package.json package-lock.json ./
RUN npm ci
COPY . .

ENV NEXT_TELEMETRY_DISABLED=1
EXPOSE 3000
# Build au démarrage, pas dans l'image : le build lit l'apparence du site dans l'API, qui n'existe pas pendant docker build
CMD ["sh", "-c", "npm run build && npm start"]
