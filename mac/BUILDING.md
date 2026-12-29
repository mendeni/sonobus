# Building and installing SonoBus on macOS
Follow these steps in order to build (and install) SonoBus on macOS.

### Installing build dependencies
To build SonoBus you'll need to install the necessary development dependencies.

- macOS with Xcode Command Line Tools installed (`xcode-select --install`)
- CMake 3.15 or later (for example, `brew install cmake`)
- Git, to clone the repository and initialize its submodules:
  `git submodule update --init --recursive`

No additional Homebrew audio or GUI libraries are required for the standard build.
Code signing and notarization are separate distribution steps, not prerequisites for compiling.

### Building
Run the build script, both the standalone application and the VST3 plugin will be built:
```
./build.sh
```

### Running and Installing
When the build finishes, the executable will be at
`../build/SonoBus_artefacts/Release/sonobus`.
Standalone an be installed with:
```
./install-standalone.sh
```
VST3 plugins can be installed with:
```
sudo ./install-vst3.sh
```
