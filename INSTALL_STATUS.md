# Scientific Software Install Status

Date: 2026-06-30

## Environment Selection

Load GNU stack:

```bash
source /home/shahi/software/env/gnu.sh
```

Load Intel oneAPI stack:

```bash
source /home/shahi/software/env/intel-oneapi.sh
```

Clean current stack:

```bash
source /home/shahi/software/env/clean.sh
```

## Intel oneAPI Stack

Installed:

- Intel oneAPI user install: `/home/shahi/intel/oneapi`
- Intel compilers: `ifx`, `icx`, `icpx`
- Intel MPI: `mpiifx`, `mpiicx`, `mpirun`
- MKL: `/home/shahi/intel/oneapi/mkl/2026.0`
- Intel software prefix: `/home/shahi/software/intel/prefix`

Built from source with Intel compilers/MPI:

- FFTW 3.3.10, parallel/MPI/OpenMP enabled
- HDF5 1.14.5, parallel/MPI/Fortran enabled
- libxc 7.0.0, C and Fortran interface enabled
- Quantum ESPRESSO 7.5: `pw`, `ph`, `pp` targets

QE Intel build flags include:

- `__MPI`
- `__MPI_MODULE`
- `__SCALAPACK`
- `__HDF5`
- `__LIBXC`
- `__FFTW3`

QE Intel links to:

- Intel MPI
- Intel MKL BLAS/LAPACK
- Intel MKL ScaLAPACK/BLACS
- Intel OpenMP runtime
- Intel-built FFTW
- Intel-built HDF5
- Intel-built libxc

Verified:

```bash
source /home/shahi/software/env/intel-oneapi.sh
mpirun -np 2 pw.x < /dev/null
```

The binary reports:

```text
Parallel version (MPI & OpenMP)
Number of MPI processes: 2
```

## GNU Stack

The copied Ubuntu 22.04 tree is present at:

```bash
/home/shahi/software/gnu
```

System GNU dependencies are installed through APT, including:

- `gfortran`
- `libgfortran5`
- `openmpi-bin`
- `libopenmpi-dev`
- `libopenblas-dev`
- `libscalapack-openmpi-dev`
- `libfftw3-dev`
- `libfftw3-mpi-dev`
- `libhdf5-openmpi-dev`
- `libxc-dev`
- `tcsh`
- CMake, Ninja, autotools, Python scientific packages

Per instruction, no copied runtime library from the old disk is being used.

Verified:

```bash
source /home/shahi/software/env/gnu.sh
mpirun -np 2 pw.x < /dev/null
```

The GNU QE binary reports:

```text
Parallel version (MPI & OpenMP)
Number of MPI processes: 2
```

Also verified:

- `wannier90.x` prints usage/help.
- `vasp_std` starts and stops only because no `INCAR` exists in the test directory.
- `vaspkit -help` runs without missing-config warning.
- `x_lapw -h` prints WIEN2k help.

VASPkit user config is installed at:

```bash
/home/shahi/.vaspkit
```

WIEN2k variables are exported by:

```bash
/home/shahi/software/env/gnu.sh
```

## Scripts

System dependencies:

```bash
/home/shahi/software/install-system-deps.sh
```

Intel oneAPI APT install, root/system install alternative:

```bash
/home/shahi/software/install-oneapi-apt.sh
```

Intel oneAPI user install:

```bash
/home/shahi/software/install-oneapi-user.sh
```

## Logs

Intel build logs:

```bash
/home/shahi/software/install-logs/intel
```

GNU build logs:

```bash
/home/shahi/software/install-logs/gnu
```
