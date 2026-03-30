# Screeps Server in Docker

## Build the docker image

`docker build . -t quick0831/screeps-server:ptr`

## Run the server

`docker run -it --rm -p 21025:21025 -v ./game:/root/game quick0831/screeps-server:ptr`

```sh
npx screeps init game
cd game
npx screeps start
```
