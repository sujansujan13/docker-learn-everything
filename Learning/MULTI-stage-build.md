A multistage build in Docker is a technique that uses multiple FROM statements within a single Dockerfile to separate the build/compilation environment from the final execution environment.

ADVANtage
- Image Optimization(size reduce)

NOTE:For optimization, we can avoid the devDependencies part in the package.json as they are not used in production

STEPS:
1.Base image but with naming 
==>FROM node:20-alpine3.20 AS base
2.Create the working directory 
==>WORKDIR /app
# BUILDER Stage
4.Start creating build code and reference/use the base image name and give a name
==>FROM base as builder
5.Copy package files, pnpm files and tsconfig files in the created working directory
==>COPY package*.json . 
==>COPY pnpm*.yaml .
6.Now install the package manager 
==>RUN pnpm install
7.Then copy the remaining code files into the woking directory 
==>COPY . .
8.IMPORTANT:now build the application in docker so as to optimize for production
==>RUN pnpm run build
# PRODUCTION Stage
9.Use the base image with custom-name and create a working dir
==>FROM base AS production
==>WORKDIR /app
10.Now copy the compiled output created by pnpm run build from the builder stage to the ./dist folder of the production image
==>COPY --from=builder /app/dist ./dist
11.Now copy the package, npm/pnpm and tsconfig configuration in the current working directory
==>COPY --from=builder /app/package*.json ./
==>COPY --from=builder /app/pnpm*.yaml ./
==>COPY --from=builder /app/tsconfig.json ./
12.Then, install the packages using the preferred package manager and remember omit/remove the packages only used for dev not production
==>RUN npm ci --omit=dev && npm cache clean --force
==>RUN corepack enable && pnpm install --prod --frozen-lockfile
13.Now, expose the port for port mapping
==>EXPOSE 4000
14.ADD the env port to run the application in exact port
==>ENV PORT=8000
15.Run the application in the container but, IMPORTANTLY, now the optimised files reside in dist folder, we have to run that file for optimization
==>CMD["node","dist/server.js"]

| npm                       | pnpm                             |
| ------------------------- | -------------------------------- |
| `npm cache clean --force` | `pnpm store prune`               |
| `npm install`             | `pnpm install`                   |
| `npm ci`                  | `pnpm install --frozen-lockfile`  |