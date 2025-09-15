FROM alpine

RUN apk update
#RUN apk add nginx

#COPY nginx.conf /etc/nginx/nginx.conf

COPY server /server

#RUN chmod 755 /script.sh

EXPOSE 80

ENTRYPOINT ["/server"]
