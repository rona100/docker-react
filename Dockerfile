FROM node:lts-alpine AS builder

WORKDIR '/app'

COPY package.json .
# COPY package-lock.json .

RUN npm install

COPY src ./src
COPY public ./public
#COPY . .

# the build would be placed at /app/build
RUN npm run build

FROM nginx
COPY --from=builder /app/build /usr/share/nginx/html

# default command of nginx is to start nginx
