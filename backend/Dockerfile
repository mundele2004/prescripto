FROM node:latest AS build

WORKDIR /backend 

COPY package*.json ./
RUN npm install
COPY . .

RUN npm install pm2 -g
CMD ["pm2-runtime", "server.js", "--name", "backend"] 
CMD ["pm2", "run", "backend"]
