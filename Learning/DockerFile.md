DockerFile in simply is a configuration file which creates an image

Install docker extension in vs code

STEPS:-

1.Choose the base image (but choose lightweight i.e. with minimum size)
2.Set the Working Directory ==> in which directory do you want to put code inside the docker container
3.Now copy the package.json, package-lock.json, pnpm-lock.yaml, pnpm-workspace.yaml inside the created directory in step-2, to keep it in the docker-container
4.Install all the dependencies in package.json inside dockerfile or docker container
5.Now copy rest of the file inside the directory created in step-2
6.node_modules is a heavy folder which shouldn't be included in the docker container so we create a .dockerignore file and code node_modules inside it
7.Provide the command to run the application inside the docker container
8.Run docker build command in terminal to build the docker image in the current working dir and also we can set custom-name
9.We can't directly access the running docker instance in our local(Host) machine, for this we have to use PORT MAPPING while running the container instance using cmd
docker run -it -p localPort:dockerPort image-name
We can also use MULTIPLE PORTS to run the container adding -p localPort:dockerPort multiple times in the command
BUT doing this is not feasible and more work so instead EXPOSE the localports in the dockerfile to the container and run docker container instance with -P ==> AUTOMATIC Post Mapping
We can also expose the ports in the RANGE like 3000-4000

SEE THE FILES CLICKING in the container

NOTE:Step-order matters for optimization, dependency installation should always be after copying package file and other npm/pnpm files to the workdir
