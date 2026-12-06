# NECESSITY
- Suppose we have a large project that consists of several independent modules, services, and packages, and we create a separate Dockerfile for each service. Now, the problem is that we have to run, configure, and manage all these containers independently. This is exactly where Docker Compose comes in.
- With the help of Docker Compose, we can define, run, and manage multiple interconnected containers (services) together using a single configuration file (`compose.yaml`) and a single command.
- Without Docker Compose: Thousands of images → Thousands of containers → Need to run and manage them independently.
- With Docker Compose: Multiple images → Multiple containers → Run and manage them together using a single command.

# INSTRUCTIONS step-wise
1. To use docker compose, first create a new file named 'docker-compose.yaml' in the root directory.
2. State the suitable VERSION as 
===>version:'5.3.0'
3. Now create the services for as many images/containers/services, that are to be used as 
===>services:
4. Now write a custom-name for a service and starts to write its configurations as 
===>nginx:
5. Inside a service, state its 
- image-name 
- container-name, if not passed will take the service name
- port-mapping
- volume-name with volume-directory
- network-name
- environment and pass environment name, value constraints as 
image:
container-name:
ports:
volumes:
networks:
environment:

6. Make any number of services as needed 
7. Create volumes for required services as
volumes:
8. Create network with the same name as used in the services, maintain consistency.
network:
  my_network:
    driver:bridge
9. Now, at the end run the command in the terminal
- to run all the services together
===> docker compose up -d 
- to run a specific service 
===> docker compose up -d 'service-name'
10. Use 'docker compose down' to stop the overall infrastructures