FROM node:22

WORKDIR /backend 

COPY package*.json ./
RUN npm install
COPY . .

RUN npm install pm2 -g
EXPOSE 4000

# Use pm2-runtime to keep container alive and manage the app
CMD ["pm2-runtime", "server.js", "--name", "backend"]
