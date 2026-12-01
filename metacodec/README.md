# MetaCodec VVenC

This fork maintains H.266 encoder changes for [MetaCodec](https://github.com/MetaCodec/MetaCodec). The main project supplies shared encoding strategies and benchmark tools. This repository is the place for changes to VVenC itself.

- `main` is the integration branch for MetaCodec patches, initially based on upstream `v1.14.0`.
- `upstream` is a fast-forward copy of Fraunhofer HHI's `master` at the last synchronization. Keep patches on branches based on `main`.
- The weekly watch reports upstream branch and release status. Update the mirror and open a review branch before bringing upstream changes into `main`.

## Synchronize upstream

```sh
git remote add upstream https://github.com/fraunhoferhhi/vvenc.git
git fetch upstream master --tags
git push origin refs/remotes/upstream/master:refs/heads/upstream
```

For a new stable release, create an integration branch from `main`, merge the chosen upstream tag into it, and open a PR targeting this fork's `main`. The upstream watch also runs on demand from Actions. The smoke check builds the encoder and decodes a test sequence with pinned VVdeC. Review the benchmark report before merging a change that affects speed or quality.

## Benchmark a candidate

```sh
cmake -S . -B build -DCMAKE_BUILD_TYPE=Release -DBUILD_SHARED_LIBS=OFF
cmake --build build --target vvencapp --parallel
```

In the MetaCodec main checkout, prepare the upstream baseline with `./build.sh`. Run `codec_bench.py run --codecs h266` with the same Y4M inputs, QP points and threads for both builds. Pass `--vvenc ../vvenc/bin/release-static/vvencapp` for the candidate. Compare the two reports with `codec_bench.py compare baseline.json candidate.json --baseline-codec h266 --candidate-codec h266`.
