docker --version

docker run -it ubuntu

touch folder1
rm folder1

exit

docker run -it alpine

docker --help

docker ps 

docker ps --help

docker images 

➜  ~ docker image rm ubuntu
Error response from daemon: conflict: unable to delete ubuntu:latest (must be forced) - container a51d7bc187d0 is using its referenced image 2260313b31c8
=> means a container is using the ubuntu image, so , in order to delete or remove the image, we have to remove/delete the container first.

docker pull alpine 

docker run -it --help
-i ==> it keeps the STDIN open i.e you are automatically inside the application i.e. root@fa93f06d49b7:/# 

docker container --help

docker container ps -a 

docker container rm "container-ids" 
==> removes the specific container with the exact id, can delete single or multiple container 

docker rm "container ids" 
==> same as above 

docker container list 

docker stop container-ids 

docker contaner list -a 

docker run ---name "custom-name" "image-name"
==> used to change the name of a container of an image 

docker run --name "custom-name" -it "image-name"

docker run -itd -P expressapp
==> d stands for detached mode, the cmd exits the STDIN but keeps the docker container running

docker run -itd -P --rm "image-name"

docker login 

docker push "repo-name"

docker pull "repo-name:tagname"

docker build -t "image-name" -f "file-name" .
==> -f lets us which file to use for building image 

docker rmi 'image-name'
==> short command to remove a specific image.