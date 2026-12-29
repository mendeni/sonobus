#!/bin/sh -xe

cd .. && rm -rf build/

git submodule update --init --recursive

./setupcmake.sh && ./buildcmake.sh
