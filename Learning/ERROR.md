 => ERROR [6/7] RUN pnpm i                                                                                                0.1s
------
 > [6/7] RUN pnpm i:
0.115 /bin/sh: pnpm: not found
------
Dockerfile:9
--------------------
   7 |     COPY pnpm-workspace.yaml .
   8 |     
   9 | >>> RUN pnpm i
  10 |     
  11 |     COPY . .
--------------------
ERROR: failed to build: failed to solve: process "/bin/sh -c pnpm i" did not complete successfully: exit code: 127

---

The build is failing because the node:20-alpine3.18 base image does not have pnpm pre-installed, which causes the /bin/sh: pnpm: not found error when Docker tries to execute RUN pnpm i.

To fix this, you need to install pnpm before calling pnpm i.

Option 1: Install pnpm globally using Corepack (Recommended)
# Enable corepack and prepare pnpm
RUN corepack enable && corepack prepare pnpm@latest --activate

Option 2: Install pnpm via npm
# Install pnpm globally using npm
RUN npm install -g pnpm
 
---
---

=> ERROR [6/7] RUN corepack enable && corepack prepare pnpm@latest --activate                                            1.2s
------
 > [6/7] RUN corepack enable && corepack prepare pnpm@latest --activate:
0.624 Preparing pnpm@latest for immediate activation...
1.165 Internal Error: Cannot find matching keyid: {"signatures":[{"sig":"MEUCICvEWkljxEhCbQ+RpCWyD16j0WW4hYM1eo09gIr6DW1NAiEA5QLes9sPoie1G7YMLTR6nuw2JZlf+017XSPa2WBgGM4=","keyid":"SHA256:DhQ8wR5APBvFHLF/+Tc+AYvPOdTpcIDqOhxsBHRwC7U"}],"keys":[{"expires":null,"keyid":"SHA256:jl3bwswu80PjjokCgh0o2w5c2U4LhQAE57gj9cz1kzA","keytype":"ecdsa-sha2-nistp256","scheme":"ecdsa-sha2-nistp256","key":"MFkwEwYHKoZIzj0CAQYIKoZIzj0DAQcDQgAE1Olb3zMAFFxXKHiIkQO5cJ3Yhl5i6UPp+IhuteBJbuHcA5UogKo0EWtlWwW6KSaKoTNEYL7JlCQiVnkhBktUgg=="}]}
1.165     at verifySignature (/usr/local/lib/node_modules/corepack/dist/lib/corepack.cjs:22688:11)
1.165     at installVersion (/usr/local/lib/node_modules/corepack/dist/lib/corepack.cjs:23037:7)
1.165     at process.processTicksAndRejections (node:internal/process/task_queues:95:5)
1.165     at async Engine.ensurePackageManager (/usr/local/lib/node_modules/corepack/dist/lib/corepack.cjs:23449:32)
1.165     at async PrepareCommand.execute (/usr/local/lib/node_modules/corepack/dist/lib/corepack.cjs:24154:27)
1.165     at async PrepareCommand.validateAndExecute (/usr/local/lib/node_modules/corepack/dist/lib/corepack.cjs:20954:22)
1.165     at async _Cli.run (/usr/local/lib/node_modules/corepack/dist/lib/corepack.cjs:21929:18)
1.165     at async Object.runMain (/usr/local/lib/node_modules/corepack/dist/lib/corepack.cjs:24227:18)
------
Dockerfile:10
--------------------
   8 |     
   9 |     # RUN pnpm i ==> error
  10 | >>> RUN corepack enable && corepack prepare pnpm@latest --activate
  11 |     
  12 |     COPY . .
--------------------
ERROR: failed to build: failed to solve: process "/bin/sh -c corepack enable && corepack prepare pnpm@latest --activate" did not complete successfully: exit code: 1

---

This build error is caused by a known Corepack signature verification issue. The npm registry keys were rotated, but the older version of Corepack bundled inside the node:20-alpine3.18 image doesn't have the updated signing keys to verify and download the latest version of pnpm. 

Fix 1: Update Corepack before configuring pnpm (Recommended)
# 1. Upgrade corepack globally first to fetch the new registry keys
RUN npm install -g corepack@latest 
# 2. Enable it and prepare pnpm
RUN corepack enable && corepack prepare pnpm@latest --activate

Fix 2: Bypass Corepack and install pnpm via npm
# Bypass corepack entirely and install pnpm directly
RUN npm install -g pnpm@latest