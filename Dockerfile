############### 
# BUİLD STAGE #
###############
FROM node:18-alpine AS builder

WORKDIR /backend

COPY backend/ .

RUN npm install

RUN npm test

############### 
# RUNTIME STAGE#
###############

FROM node:18-alpine

WORKDIR /backend

COPY --from=builder /backend /backend

ENV NODE_ENV=production

EXPOSE 3000

USER node

CMD ["npm", "start"]