FROM nginx:alpine

RUN rm -rf /usr/share/nginx/html/*
COPY . /usr/share/nginx/html/
RUN rm -rf /usr/share/nginx/html/Dockerfile \
           /usr/share/nginx/html/Jenkinsfile \
           /usr/share/nginx/html/.git
