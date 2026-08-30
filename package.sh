#!/usr/bin/env bash
# Clean-build all platforms and pack an Aminet LHA.

set -e

CLEAN=1 ./build_os3.sh
cp -f out/AudioPlayer_OS3.mcc bundle/MCC_AudioPlayer/MCC/AudioPlayer_OS3.mcc

CLEAN=1 ./build_os4.sh
cp -f out/AudioPlayer_OS4.mcc bundle/MCC_AudioPlayer/MCC/AudioPlayer_OS4.mcc

CLEAN=1 ./build_morphos.sh
cp -f out/AudioPlayer_MorphOS.mcc bundle/MCC_AudioPlayer/MCC/AudioPlayer_MorphOS.mcc

mkdir -p bundle/MCC_AudioPlayer/Developer/include/mui
cp -f include/mui/AudioPlayer_mcc.h bundle/MCC_AudioPlayer/Developer/include/mui/AudioPlayer_mcc.h
mkdir -p bundle/MCC_AudioPlayer/Developer/Autodocs
cp -f docs/MCC_AudioPlayer.doc bundle/MCC_AudioPlayer/Developer/Autodocs/MCC_AudioPlayer.doc

mkdir -p out
cd bundle
rm -f ../out/MCC_AudioPlayer.lha

if [[ "$(uname -s)" == "Darwin" ]]; then
    LHA_OPTS="a -v --ignore-mac-files"
else
    LHA_OPTS="a -v"
fi

if [[ -f MCC_AudioPlayer.info ]]; then
    lha $LHA_OPTS ../out/MCC_AudioPlayer.lha MCC_AudioPlayer MCC_AudioPlayer.info
else
    lha $LHA_OPTS ../out/MCC_AudioPlayer.lha MCC_AudioPlayer
fi

echo "Created out/MCC_AudioPlayer.lha"
