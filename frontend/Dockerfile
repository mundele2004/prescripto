FROM node:22

WORKDIR /frontend

COPY package*.json ./
RUN npm install 
COPY . .

RUN npm install pm2 -g
EXPOSE 5173
# CMD ["npm", "run", "dev"]
