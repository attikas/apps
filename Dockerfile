FROM node:22 AS build
RUN npm install -g serve # A simple webserver
WORKDIR /app
COPY package*.json ./
RUN npm install
COPY . .
RUN npm run build

FROM nginx:alpine
COPY --from=build /app/build /usr/share/nginx/html
COPY --from=build /app/nginx/nginx.conf /etc/nginx/conf.d/default.conf
EXPOSE 90
# CMD ["serve", "-s", "build", "-l", "3000"]
CMD ["/usr/sbin/nginx", "-g", "daemon off;"]