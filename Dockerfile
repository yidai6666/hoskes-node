FROM python:3.12-alpine
RUN apk add --no-cache curl ca-certificates
WORKDIR /app
COPY boot.sh /app/boot.sh
RUN chmod +x /app/boot.sh
EXPOSE 3000/tcp
CMD ["sh","/app/boot.sh"]
