- docker pull image
=> only pulls the images locally or from docker hub, doesn't run the container 

- docker run -it images 
=> run the container for that particular image, if it is not locally available in the system, it pulls from the docker hub but runs directly if available locally  

-i => keep standard STDIN open

docker container --help

docker container ps -a

docker container rm container ID

!We can't delete the running container, so first we have to stop it using 
docker stop container ID

and to remove multiple container
# docker container rm multiple container ID