all: run

.PHONY: image
image: Dockerfile
	docker buildx build --pull --platform linux/amd64,linux/arm64 -t xbolo-tracker .

.PHONY: run
run: Dockerfile image
	docker run -it -p 40000:40000 xbolo-tracker
