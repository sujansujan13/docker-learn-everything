# NECESSITY
- Docker containers, by default, can't communicate with each other, the host machines and the external networks such as Internet

# DEFINITION
- Docker networking allows containers to communicate with each other, the host machine, and external networks such as the internet.
- It determines how containers connect and exchange data.

# CONTEXT
- Whenever a container is run, it is automatically connected with a docker network, essentially the bridge one
- If i ran a nginx container and then busybox container, they are simultaneously connected to a single network, essentially bridge, now what is the use of it ?
- Well, the basic/most important use is that the two containers can communicate with each other.
- ## How to know exactly that they can communicate or not 
===> With the command docker exec 'container_name(more ip)' ping 'IP address of second'
- ## How to create a user-defined network
===> With the command docker network create 'network-name'

# TYPES
---
1. Bridge Network -> Default Network -> Containers communicate through a virtual network.
2. User Defined Network -> network created by the computer user 

## 1.USER_DEFINED NETWORK
- Command to create ==> docker network 'custom-name'
- ## how to connect a container to a user-defined docker network 
- ===>docker run -itd --network='network-name' --rm --name=alpine_container alpine
- create second container and connect with the same network 
- ## how to establish the communication between the two containers connected with the user-defined network
- ===>docker exec alpine_container ping 'second container IP"
- but in case of user-defined network, we might also the name of the container instead of the IP - how ==> because the dns is configured automatically 
- ===>docker exec alpine_container ping alpine_container_2



COMMAND 
---
docker network ==> Manage networks

docker network ls ==> lists networks 

docker network inspect 'network-name' ==> Displays info about the particular network

docker run -itd --rm --name=nginx_container nginx ==>running nginx container from dockerhub and instantly connected with the bridge network

docker exec busybox_container ping 172.17.0.2 

docker network create ishnet

docker run -itd --network='network-name' --rm --name=alpine_container alpine
