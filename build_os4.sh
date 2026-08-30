#!/usr/bin/env bash
# Build using the Dockerized Amiga compiler. Set CLEAN=1 to clean first.

set -e

if [[ "${CLEAN}" == "1" ]]; then
	docker run --rm \
	-v ${PWD}:/work \
	-e USER=$(id -u) -e GROUP=$(id -g) -e DEBUG=${DEBUG} \
	sacredbanana/amiga-compiler:ppc-amigaos make -f Makefile.OS4 clean
fi

docker run --rm \
	-v ${PWD}:/work \
	-e USER=$(id -u) -e GROUP=$(id -g) -e DEBUG=${DEBUG} \
	sacredbanana/amiga-compiler:ppc-amigaos make -f Makefile.OS4
