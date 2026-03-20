FROM node:22

WORKDIR /frontend

COPY package*.json ./
RUN npm install 
COPY . .

RUN npm install pm2 -g
CMD ["pm2", "start", "npm", "--name", "frontend", "--", "run", "dev", "--", "--host"]
