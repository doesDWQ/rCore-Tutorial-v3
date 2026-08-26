DOCKER_TAG ?= rcore-tutorial-v3:latest
.PHONY: docker build_docker
	
docker:
	docker run --rm -it -v ${PWD}:/mnt -w /mnt --name rcore-tutorial-v3 ${DOCKER_TAG} bash

build_docker: 
	docker build -t ${DOCKER_TAG} --target build .

docker_daemon:
	docker run -dit -v ${PWD}:/mnt -v /data/code/study/myOs:/data/code/myOs  -w /mnt --name rcore-tutorial-v3 ${DOCKER_TAG} bash -c 'tail -f /dev/null'

fmt:
	cd easy-fs; cargo fmt; cd ../easy-fs-fuse cargo fmt; cd ../os ; cargo fmt; cd ../user; cargo fmt; cd ..

