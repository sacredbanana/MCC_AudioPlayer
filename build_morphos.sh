#!/usr/bin/env bash
# Build using the Dockerized Amiga compiler. Set CLEAN=1 to clean first.

set -e

if [[ "${CLEAN}" == "1" ]]; then
	docker run --rm \
	-v ${PWD}:/work \
	-e USER=$(id -u) -e GROUP=$(id -g) -e DEBUG=${DEBUG} \
	sacredbanana/amiga-compiler:ppc-morphos make -f Makefile.MorphOS clean
fi

docker run --rm \
	-v ${PWD}:/work \
	-e USER=$(id -u) -e GROUP=$(id -g) -e DEBUG=${DEBUG} \
	sacredbanana/amiga-compiler:ppc-morphos make -f Makefile.MorphOS
