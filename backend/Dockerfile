FROM node:22

WORKDIR /backend 

COPY package*.json ./
RUN npm install
COPY . .

RUN npm install pm2 -g
EXPOSE 4000
CMD ["pm2-runtime", "start", "server.js", "--name", "backend"]
