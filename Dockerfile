FROM node:22-bookworm-slim

WORKDIR /app

ENV NODE_ENV=production \
    PORT=3000 \
    POS_DATA_DIR=/app/data \
    POS_PUBLIC_HOSTS=pnh.yabildistributors.com

COPY party-home-pos/ /app/

RUN mkdir -p /app/data/images && chmod 0750 /app/data /app/data/images

EXPOSE 3000

CMD ["node", "server/local.mjs"]
