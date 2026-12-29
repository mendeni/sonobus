#!/bin/sh -xe

cd .. && rm -rf build/

git submodule update --init --recursive

./setupcmake.sh && ./buildcmake.sh

STANDALONE="build/SonoBusMendeni_artefacts/Release/Standalone/SonoBusMendeni.app"

if [ -e $STANDALONE ]; then
  echo -e "\nYay, build is successful :)\n\n    open ../$STANDALONE   # — approve the Microphone prompt on first launch\n\n"
else
  echo -e "\n\n    Build appears to have failed :( \n\n"
fi
