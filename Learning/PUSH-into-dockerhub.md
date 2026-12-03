docker hub is a web-technology used to store the docker images in a repository 

STEPS :-
1.First sign in with google or any other method in https://hub.docker.com, then you will be directed to your docker account 
2.Then click on Go to Hub or the square box link, you will be directed to your repositories 
3.Then click on Create a repository, enter repository name, short description and choose either private or public and then click create, 
4.The repository is created with your name/repo-name to make it unique and you have to use only that name while building the image in the terminal and to push to the dockerhub, the names must match 
5.Now delete the previous image and build new image with the exact name of that in the docker hub
==>docker build -t "repo-name" .
6.Now login to docker in terminal
==>docker login 
You will be given one-time device confirmation code and a link, click on that link and paste the code and click confirm, login succeeded msg will be printed in terminal 
7.Now push it into docker-hub with the same name
==>docker push "repo-name"
8.After the push successful, return to the web and refresh the page
9.Now you can delete the image in the docker and pull it from the hub 
==>docker pull sujanrajpandey2/express-app:tagname