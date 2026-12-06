# NECESSITY
- Let's suppose we ran a container, the problem is, whenever we stop the container, the date inside the container is automatically removed, which can be solved by using docker volumes
- Basically solves data inpersistency problem 

# CONTEXT
- We run a container named ubuntu which will be pulled from dockerhub.
- Then we will use ls command to list the directories and cd home to forward to the home dir.
- Again, we use ls and cd to forward to ubuntu dir which have no content
- So we make a file here by using ===> cat >> pandey.txt 
This is a docker learning session.
- ctrl+c to exit and verify in the same way using ===> cat pandey.txt and now exit, the file and the file-content are also removed/deleted

# TWO ways of STORING the lost data
---

1. using local machine ==> store/save in the local/host machine 
2. Docker volumes ==> inside docker which stores the files 

# CONNECTING docker to create/save files in the local machine
- by connecting the local/host machine path with the docker container path as 
===> -v host machine path: docker container path 
- and running the container, creating the file inside the directory using cat command

===> docker run -it \
-v 'host machine path':'docker container path' \
--rm \
'docker container'
- inside docker concerning container 
cat >> 'filename' 
'The message'

# CREATING AND SAVING files in docker VOLUMES
- create docker volume file using cmd 
===> docker volume create 'volume-file-name'
- now connect the docker volume with the container and create file and write its content
===> docker run -it \
--rm \
-v 'volume-name':'docker container dir' 'container-name'

# COMMANDS 

===> docker volume 

===> docker volume create 'volume-file-name'

===>  docker run -it \
--rm \
-v 'volume-name':'docker container dir' 'container-name'