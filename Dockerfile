FROM node:18

WORKDIR /app

COPY node /app/node
COPY python /app/python

RUN apt update && apt install -y python3 python3-pip

RUN cd node && npm install
RUN pip3 install -r python/requirements.txt

EXPOSE 3000

CMD ["node","node/server.js"]
