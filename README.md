# MetaCodec VVenC

## MetaCodec maintenance

This fork maintains H.266 encoder changes for [MetaCodec](https://github.com/MetaCodec/MetaCodec). The main project supplies shared encoding strategies and benchmark tools. This repository is the place for changes to VVenC itself.

- `main` is the integration branch for MetaCodec patches, initially based on upstream `v1.14.0`.
- `upstream` is a fast-forward copy of Fraunhofer HHI's `master` at the last synchronization. Keep patches on branches based on `main`.
- The weekly watch reports upstream branch and release status. The GitHub banner for `main` compares the stable baseline with upstream development. Check the tracking branch for synchronization status. [Upstream tracking status](https://github.com/MetaCodec/vvenc/compare/upstream...fraunhoferhhi:vvenc:master)

### Synchronize upstream

```sh
git remote add upstream https://github.com/fraunhoferhhi/vvenc.git
git fetch upstream master --tags
git push origin refs/remotes/upstream/master:refs/heads/upstream
```

For a new stable release, create an integration branch from `main`, merge the chosen upstream tag into it, and open a PR targeting this fork's `main`. The upstream watch also runs on demand from Actions. The smoke check builds the encoder and decodes a test sequence with pinned VVdeC. Review the benchmark report before merging a change that affects speed or quality.

### Benchmark a candidate

```sh
cmake -S . -B build -DCMAKE_BUILD_TYPE=Release -DBUILD_SHARED_LIBS=OFF
cmake --build build --target vvencapp --parallel
```

In the MetaCodec main checkout, prepare the upstream baseline with `./build.sh`. Run `codec_bench.py run --codecs h266` with the same Y4M inputs, QP points and threads for both builds. Pass `--vvenc ../vvenc/bin/release-static/vvencapp` for the candidate. Compare the two reports with `codec_bench.py compare baseline.json candidate.json --baseline-codec h266 --candidate-codec h266`.

## Upstream VVenC

![VVenC Logo](https://github.com/fraunhoferhhi/vvenc/wiki/img/VVenC_RGB_small.png)

VVenC, the Fraunhofer Versatile Video Encoder, is a fast and efficient software H.266/VVC encoder implementation with the following main features:
- Easy to use encoder implementation with five predefined quality/speed presets;
- Perceptual optimization to improve subjective video quality, based on the XPSNR visual model;
- Extensive frame-level and task-based parallelization with very good scaling;
- Frame-level single-pass and two-pass rate control supporting variable bit-rate (VBR) encoding.

## Information

See the [Wiki-Page](https://github.com/fraunhoferhhi/vvenc/wiki) for more information:

* [Build information](https://github.com/fraunhoferhhi/vvenc/wiki/Build)
* [Usage documentation](https://github.com/fraunhoferhhi/vvenc/wiki/Usage)
* [VVenC performance](https://github.com/fraunhoferhhi/vvenc/wiki/Encoder-Performance)
* [License](https://github.com/fraunhoferhhi/vvenc/wiki/License)
* [Publications](https://github.com/fraunhoferhhi/vvenc/wiki/Publications)
* [Version history](https://github.com/fraunhoferhhi/vvenc/wiki/Changelog)

## Build

VVenC uses CMake to describe and manage the build process. A working [CMake](https://cmake.org/) installation is required to build the software. In the following, the basic build steps are described. Please refer to the [Wiki](https://github.com/fraunhoferhhi/vvenc/wiki/Build) for the description of all build options.

### How to build using CMake?

To build using CMake, create a `build` directory and generate the project:

```sh
mkdir build
cd build
cmake .. <build options>
```

To actually build the project, run the following after completing project generation:

```sh
cmake --build .
```

For multi-configuration projects (e.g. Visual Studio or Xcode) specify `--config Release` to build the release configuration.

### How to build using GNU Make?

On top of the CMake build system, convenience Makefile is provided to simplify the build process. To build using GNU Make please run the following:

```sh
make install-release <options>
```

Other supported build targets include `configure`, `release`, `debug`, `relwithdebinfo`, `test`,  and `clean`. Refer to the Wiki for a full list of supported features.

## Citing

Please use the following citation when referencing VVenC in literature:

```bibtex
@InProceedings{VVenC,
  author    = {Wieckowski, Adam and Brandenburg, Jens and Hinz, Tobias and Bartnik, Christian and George, Valeri and Hege, Gabriel and Helmrich, Christian and Henkel, Anastasia and Lehmann, Christian and Stoffers, Christian and Zupancic, Ivan and Bross, Benjamin and Marpe, Detlev},
  booktitle = {Proc. IEEE International Conference on Multimedia Expo Workshops (ICMEW)},
  date      = {2021},
  title     = {VVenC: An Open And Optimized VVC Encoder Implementation},
  doi       = {10.1109/ICMEW53276.2021.9455944},
  pages     = {1-2},
}
```

## Contributing

Feel free to contribute. To do so:

* Fork the current-most state of the master branch
* Apply the desired changes
* For non-trivial contributions, add your name to [AUTHORS.md](./AUTHORS.md)
* Create a pull-request to the upstream repository

## License

Please see [LICENSE.txt](./LICENSE.txt) file for the terms of use of the contents of this repository.

For more information, please contact: vvc@hhi.fraunhofer.de

**Copyright (c) 2019-2026, Fraunhofer-Gesellschaft zur Förderung der angewandten Forschung e.V. & The VVenC Authors.**

**All rights reserved.**

**VVenC® is a registered trademark of the Fraunhofer-Gesellschaft zur Förderung der angewandten Forschung e.V.**
