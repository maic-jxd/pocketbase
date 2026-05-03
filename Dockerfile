FROM alpine:latest

# Versión de PocketBase
ARG PB_VERSION=0.22.18

RUN apk add --no-cache unzip ca-certificates

# Descargar y preparar PocketBase
ADD https://github.com/pocketbase/pocketbase/releases/download/v${PB_VERSION}/pocketbase_${PB_VERSION}_linux_amd64.zip /tmp/pb.zip
RUN unzip /tmp/pb.zip -d /pb/

# Exponer el puerto
EXPOSE 8080

# Comando para arrancar PocketBase
# Usamos --dir=/pb/pb_data para que los datos vivan en esa carpeta del contenedor
CMD ["/pb/pocketbase", "serve", "--http=0.0.0.0:8080", "--dir=/pb/pb_data"]