# TISEAN

TISEAN is a package of about 80 programs for nonlinear time-series analysis: embedding, correlation dimension, Lyapunov exponents, nonlinear prediction and noise reduction, surrogate data, and more.
It was written by Rainer Hegger, Holger Kantz and Thomas Schreiber, and is described in R. Hegger, H. Kantz and T. Schreiber, *Practical implementation of nonlinear time series methods: The TISEAN package*, Chaos **9**, 413 (1999), [doi:10.1063/1.166424](https://doi.org/10.1063/1.166424).
The original release is on the [TISEAN website](https://www.pks.mpg.de/tisean/).

This repository has the current version of TISEAN 3.0.1, with bug fixes, builds for today's compilers on Linux and macOS, a modern command line, and tests that run on every change. Alongside it is an [archive build](#archive-build-of-the-original-301) of the original 3.0.1, exactly as released in 2007, for reproducing results computed with it.

This is not an official TISEAN release.

## Quick start

There are two ways to get it. Downloading the programs is the easiest and most reliable; build from source to work on the code, or on macOS.

**Download the programs** for x86-64 Linux: statically linked, so they need nothing installed, and built and tested by continuous integration:

```sh
curl -LO https://github.com/martykube/tisean/releases/latest/download/tisean-linux-x86_64.tar.gz
tar xzf tisean-linux-x86_64.tar.gz && cd tisean-*-linux-x86_64
```

**Or build from source.** You need a C compiler, a Fortran compiler, `make`, `git` and `python3`:

```sh
sudo apt install build-essential gfortran git python3     # Debian, Ubuntu; on macOS: brew install gcc
git clone https://github.com/martykube/tisean.git && cd tisean
./configure && make
```

**Either way, check it and try it** on the Hénon map:

```sh
python3 tests/run_tests.py                   # every case should pass
./tisean henon -l1000 -V0 -o henon.dat       # 1000 points of the Hénon map
./tisean d2 -d1 -M1,4 -t10 -V0 henon.dat     # correlation dimension: writes henon.dat.d2, .c2, .h2
./tisean --format tsv mutual -V0 henon.dat   # mutual information, as a table
```

Nothing is installed. To install it, and for macOS, other compilers and the FORTRAN 77 build, see [BUILDING.md](BUILDING.md). Windows: use WSL.

## Using TISEAN

Each program does one job and is run from the command line.
`tisean --list` lists them; `<program> -h` (or `--help`) shows its options, and `--version` prints the version.
The full manual is in [docs/](docs/) (open `index.html`) and on the [TISEAN website](https://www.pks.mpg.de/tisean/Tisean_3.0.1/index.html).

Programs read a data file named on the command line (or standard input) and write to standard output or to files named after the input (`henon.dat.d2`, replacing any from an earlier run; `-o` names the output instead).
`-V0` turns off the progress messages.
A program that cannot do what was asked exits with a nonzero status and a message on standard error, so a script or an agent can rely on the status:

| Status | Meaning |
|---|---|
| 0 | done (also for `-h`, `--help` and `--version`) |
| 26 | a data file cannot be opened |
| 27 | an option the program does not know |
| 28 | a required option is missing (the usage follows) |
| other | the program's own checks, for instance a series too short for the embedding |

### The `tisean` command

`tisean d2 -M1,4 data.dat` is the same as `d2 -M1,4 data.dat`. It finds the programs next to itself, so only `tisean` needs to be on your PATH ([BUILDING.md](BUILDING.md)).
`--format tsv` or `--format json` converts a program's standard output, and `--convert` converts output files written earlier:

```sh
tisean --format json mutual -V0 data.dat > mutual.json
tisean --format tsv --convert data.dat.d2
```

## History

TISEAN 3.0.1 (2007) was the authors' last release. Since then: bug fixes (crashes, hangs, out-of-range reads, wrong results), builds for current compilers with tests in continuous integration, `--help` and `--version`, the `tisean` command, and reliable exit statuses.
[CHANGELOG.md](CHANGELOG.md) lists every change by program and says whether it changes the output; `git diff upstream-3.0.1` shows them all.
The authors' own fixes from 2007–2015 are merged with their original commits (tag `authors-2015`), and many fixes since were developed for [hctsa](https://github.com/benfulcher/hctsa).

## Archive build of the original 3.0.1

Some fixes change results, so a result computed with 3.0.1 may not be reproduced exactly by the current version.
For those, 3.0.1 is kept here as released: compiled unmodified with the compilers of 2007 (gcc 4.1, g77 3.4) and statically linked, so it runs on any x86-64 Linux with nothing installed:

```sh
curl -LO https://github.com/martykube/tisean/releases/download/tisean-3.0.1-2007-3f93f9f240d2/tisean-3.0.1-2007-bin.tar.gz
tar xzf tisean-3.0.1-2007-bin.tar.gz && cd tisean-3.0.1-2007
bin/henon -l1000 -V0 -o henon.dat && bin/d2 -d1 -M1,4 -t10 -V0 henon.dat
```

The same release has the programs as a Docker image, and `docker/tisean-2007` is the recipe that rebuilds them from the original source; see its [ARCHIVE.md](docker/tisean-2007/ARCHIVE.md).

**Same code as the original.** The first commit of this repository, tagged `upstream-3.0.1`, holds the same files as the release on the [TISEAN website](https://www.pks.mpg.de/tisean/TISEAN_3.0.1.tar.gz), whose SHA-256 is `cd6662505a2e411218f5d34ccb8bf206a6148b6c79b1cc8e4fa4dc11dfd00534`.
To check, compare the SHA-256 of the sorted file checksums, which is `0c3b1c8df28dc6c8388c50698308b59a81082cb0ff66948380980b7859a80b70` for both:

```sh
mkdir orig && git archive upstream-3.0.1 | tar x -C orig                      # from this repository
tar xzf TISEAN_3.0.1.tar.gz && mv Tisean_3.0.1 orig                           # or from the website
cd orig && find . -type f | LC_ALL=C sort | xargs sha256sum | sha256sum
```

## Citing

If you use TISEAN, please cite R. Hegger, H. Kantz and T. Schreiber, Chaos **9**, 413 (1999), [doi:10.1063/1.166424](https://doi.org/10.1063/1.166424), and, for the surrogate data programs, T. Schreiber and A. Schmitz, *Surrogate time series*, Physica D **142**, 346 (2000), [doi:10.1016/S0167-2789(00)00043-9](https://doi.org/10.1016/S0167-2789(00)00043-9).

For a reproducible result, also give the version of the programs used: the line `d2 --version` prints, which names the repository, the commit and the build date, or, for the original, the release `tisean-3.0.1-2007` and the tag `upstream-3.0.1`.

## License

TISEAN is licensed under the GNU General Public License, version 2 or later (see [COPYING](COPYING)).
The copyright to each program is held by the authors named in its source code.
Changes in this repository are under the same license.
