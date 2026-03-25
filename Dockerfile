# build stage
FROM alpine:3.19 AS build
RUN apk add --no-cache build-base
WORKDIR /src
COPY main.c .
RUN gcc -g -O0 -o crash139 main.c

# runtime stage
FROM alpine:3.19
WORKDIR /app
COPY --from=build /src/crash139 /app/crash139
CMD ["/app/crash139"]
