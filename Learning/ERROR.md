pnpm: not found — pnpm is not installed or enabled inside the Docker image.



Cannot find matching keyid — the older Corepack bundled with your Node 20 image cannot verify the pnpm package signature.

The issue is that pnpm is not installed, and the older Corepack has a signature verification problem.

**Recommended fix: Install pnpm directly using npm.**

Replace your Dockerfile commands with:

```
FROM node:24-alpine

WORKDIR /app

# Install pnpm
RUN npm install -g pnpm@10

# Copy dependency files
COPY package.json pnpm-lock.yaml pnpm-workspace.yaml ./

# Install dependencies
RUN pnpm install --frozen-lockfile

# Copy source code
COPY . .
```

**Remember:**

- `npm install -g pnpm@10` installs pnpm globally inside the container.
- `--frozen-lockfile` installs dependencies without modifying the lockfile.
- Use the same pnpm version as your project.

**Alternative:** If you prefer Corepack, update it first:

```
RUN npm install -g corepack@latest
RUN corepack enable && corepack prepare pnpm@10 --activate
```