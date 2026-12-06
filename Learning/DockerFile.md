# Dockerfile

## 1. Definition

A **Dockerfile** is a configuration/instruction file that tells Docker how to build a Docker Image.

It contains a sequence of instructions, such as:

- Which base image to use.
- Where to place the application code.
- How to install dependencies.
- Which port the application uses.
- How to start the application.

**Mental Model:**

Dockerfile = Recipe → Docker Image = Prepared Package → Container = Running Instance.

## 2. Initial Setup

- Install Docker Desktop.
- Install the Docker extension in VS Code (optional, but useful for managing images, containers, volumes, etc.).
- Create a file named exactly `Dockerfile` (without any extension).

## 3. Steps to Create a Dockerfile

**Step 1: Choose the Base Image (`FROM`)**

Choose an appropriate base image for your application.

- Prefer lightweight images to reduce image size.
- For Node.js, you can use `node:24-slim`.
- Alpine images are also available, but some packages may have compatibility issues.

**Step 2: Set the Working Directory (`WORKDIR`)**

Specify the directory inside the container where you want to keep your application code.

Example: `/app`

**Step 3: Copy Dependency Files (`COPY`)**

Copy the dependency-related files from your local project into the working directory inside the container.

For an npm project:

- `package.json`
- `package-lock.json`

For a pnpm project:

- `package.json`
- `pnpm-lock.yaml`
- `pnpm-workspace.yaml` (for workspaces)

**Step 4: Install Dependencies (`RUN`)**

Install all the required dependencies inside the container.

- npm: `npm ci`
- pnpm: `pnpm install --frozen-lockfile`

**Step 5: Copy the Remaining Application Files (`COPY`)**

Copy the remaining source code and required files into the working directory inside the container.

**Step 6: Create a `.dockerignore` File**

Similar to `.gitignore`, `.dockerignore` prevents unnecessary files from being included in the Docker build context.

Common entries:

- `node_modules`
- `.git`
- `.env`
- `npm-debug.log`

This helps reduce build time, unnecessary data transfer, and the risk of accidentally including sensitive files.

**Step 7: Expose the Application Port (`EXPOSE`)**

Specify the port on which the application listens inside the container.

Example: `EXPOSE 3000`

**Important:** `EXPOSE` does not publish the port to your local machine. It only documents the intended container port.

**Step 8: Provide the Startup Command (`CMD`)**

Specify the command that should execute when the container starts.

Example: `CMD ["node", "server.js"]`

## 4. Build the Docker Image

After creating the Dockerfile, execute the following command from the project root directory:

`docker build -t my-node-app .`

- `docker build` → Builds the Docker image.
- `-t` → Assigns a name/tag to the image.
- `my-node-app` → Custom image name.
- `.` → Specifies the current directory as the build context.

## 5. Run the Docker Container (Port Mapping)

By default, container ports are not published to your host machine.

To access your application through your browser, we need **Port Mapping**.

`docker run -p 3000:3000 my-node-app`

**Syntax:** `-p hostPort:containerPort`

- First port → Port on your local/host machine.
- Second port → Port inside the Docker container.

You can map multiple ports by using `-p` multiple times:

`docker run -p 3000:3000 -p 4000:4000 my-node-app`

### Automatic Port Mapping (`-P`)

Instead of manually mapping ports, we can use:

`docker run -P my-node-app`

- `-P` automatically publishes all ports declared using `EXPOSE` (or `--expose`).
- Docker assigns random available host ports to those container ports.
- Use `docker ps` or `docker port <container-name>` to check the assigned ports.

**NOTE:**

- `EXPOSE` only documents container ports.
- `-P` publishes exposed ports using randomly assigned host ports.
- `-p` gives us control over the exact host and container port mapping.
- For a port range, explicit mapping is also possible, e.g. `-p 3000-4000:3000-4000`.

## 6. Important Things to Remember

**Dockerfile instruction order matters for build optimization.**

Always follow this order:

1. Copy dependency files first.
2. Install dependencies.
3. Copy the remaining source code.

**WHY?**

Docker uses a layer-based build cache. When your source code changes, Docker can reuse the previously cached dependency installation layer as long as the dependency files and earlier instructions remain unchanged.

This saves unnecessary time during repeated builds.

---

## 7. Practical Code Example

Suppose we have a simple Node.js + Express application.

**Project Structure:**

```text
my-node-app/
│
├── Dockerfile
├── .dockerignore
├── package.json
├── package-lock.json
└── server.js
```

**Dockerfile**

```dockerfile
# 1. Choose the base image
FROM node:24-slim

# 2. Set the working directory
WORKDIR /app

# 3. Copy dependency files
COPY package*.json ./

# 4. Install dependencies
RUN npm ci --omit=dev

# 5. Copy the remaining application files
COPY . .

# 6. Document the application port
EXPOSE 3000

# 7. Start the application
CMD ["node", "server.js"]
```

**.dockerignore**

```dockerignore
node_modules
.git
.env
npm-debug.log
```

**server.js**

```javascript
const express = require("express");

const app = express();
const PORT = process.env.PORT || 3000;

app.get("/", (req, res) => {
  res.send("Hello from Docker!");
});

// Listen on all network interfaces inside the container
app.listen(PORT, "0.0.0.0", () => {
  console.log(`Server running on port ${PORT}`);
});
```

**Build and Run:**

```bash
# Build the image
docker build -t my-node-app .

# Run the container with port mapping
docker run --name my-node-container -p 3000:3000 my-node-app
```

Now visit:

`http://localhost:3000`

You should see:

`Hello from Docker!`

**Remember:** `-it` is not mandatory for running an application. Use `-it` when you need an interactive terminal, and `-d` when you want the container to run in the background.

---

## Official Documentation

- [Dockerfile Overview](https://docs.docker.com/build/concepts/dockerfile/)
- [Dockerfile Reference](https://docs.docker.com/reference/dockerfile/)
- [Docker Build Cache](https://docs.docker.com/learn/content/how-image-layers-and-the-build-cache-work/)
- [Docker Container Run & Port Mapping](https://docs.docker.com/reference/cli/docker/container/run/)
- [Docker Port Publishing](https://docs.docker.com/engine/network/port-publishing/)
