FROM node:22-alpine

WORKDIR /app

COPY package.json .
# COPY pnpm-lock.yaml .
# COPY pnpm-workspace.yaml .
COPY pnpm*.yaml .
COPY tsconfig.json .

# can write COPY package*.json .

# RUN pnpm i ==> error
RUN npm install -g corepack@latest
RUN corepack enable && corepack prepare pnpm@latest --activate

COPY . .

# EXPOSE 3000 4000 5000
# EXPOSE 3000-3005
EXPOSE 4000

CMD ["pnpm", "dev"] 