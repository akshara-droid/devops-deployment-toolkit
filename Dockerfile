FROM nginx:alpine
LABEL project="WEB"
COPY app/index.html /usr/share/nginx/html/
ENV APP_NAME="My Web App"
EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]

