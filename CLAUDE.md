# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## What this is

This is **not a source-code project** — it is a manually-maintained installation tree of compiled scientific/DFT/materials-science software for a single workstation (Ubuntu 26.04). It holds built toolchains, downloaded source tarballs, build logs, and shell scripts that select between two parallel software stacks. Work here is mostly: building software from the bundled tarballs, fixing broken library/path references, and keeping the environment scripts consistent with what is actually installed on disk.

There is no VCS (`git` is not initialized), no test runner for this tree itself, and no single build command. Each scientific package has its own build system (autotools, CMake, or a hand-edited `makefile.include` / `make.inc`).

## The two environment stacks

The central abstraction is **two mutually-exclusive software stacks**, switched via `source`-able scripts in `env/`. Never load both at once.

- `env/gnu.sh` — GNU/gfortran + OpenMPI 5.0.6 + OpenBLAS/FFTW/HDF5/libxc/ELPA built under `gnu/`. Sets `SOFTWARE_ENV=gnu`.
- `env/intel-oneapi.sh` — Intel oneAPI (`ifx`/`icx`/`mpiifx`) + MKL, sourcing `~/intel/oneapi/setvars.sh`. Software under `intel/`. Sets `SOFTWARE_ENV=intel-oneapi`.
- `env/clean.sh` — sourced first by both of the above; surgically strips any `gnu/`, `intel/`, and oneAPI prefixes out of `PATH`/`LD_LIBRARY_PATH`/etc. and unsets the compiler/`*_ROOT` vars. Run it before switching stacks.

```bash
source /home/shahi/software/env/clean.sh        # reset
source /home/shahi/software/env/gnu.sh          # GNU stack
source /home/shahi/software/env/intel-oneapi.sh # Intel stack
echo $SOFTWARE_ENV; which pw.x; which mpirun    # confirm active stack
```

`env/gnu.sh` and `env/intel-oneapi.sh` are the **source of truth for installed paths and versions**. When a tool can't be found or links the wrong library, edit the `*_ROOT` exports and the `PATH`/`LD_LIBRARY_PATH` lines there rather than patching individual packages.

The active VASP is **6.5.1**, built once per stack: `gnu/VASP/VASP/vasp.6.5.1/bin` (gfortran/OpenMPI/OpenBLAS) and `intel/VASP/vasp.6.5.1/bin` (ifx/MKL/Intel MPI). Both come from the single source tree `gnu/VASP/VASP/vasp.6.5.1/` via `build/` (GNU) and `build-intel/` (Intel); its active `makefile.include` should be the GNU one (`makefile.include.gnu-openmpi`), with `makefile.include.intel-oneapi` swapped in only to rebuild the Intel binaries. Each binary links only its own runtime, so never run a stack's VASP under the other environment (the GNU build needs `libgfortran`/OpenMPI; the Intel build needs `libintlc`/MKL/Intel MPI). An older `vasp.6.4.2` tree also exists but is not referenced by the env scripts.

## Layout

- `gnu/` — GNU-stack builds and source trees: OpenMPI, OpenBLAS, FFTW, HDF5, libxc, ELPA, ScaLAPACK, QE 7.4 (`q-e-qe-7.4`) + QE 7.5 (`QE7.5`), Wannier90 (serial + `-mpi`), WannierTools, VASP, VASPkit, Atomkit, ShengBTE, thirdorder, DFT-D3, WIEN2k, FullProf.
- `intel/` — Intel-stack mirror: `prefix/` (FFTW/HDF5/libxc/QE built with Intel compilers), `VASP/`, `wannier90-qe-7.5/`, `build/`, `src/`.
- `env/` — the stack-selection scripts described above.
- `install-logs/{gnu,intel}/` — `configure`/`make`/`install` logs and QE test-suite reports from prior builds. Check these first when diagnosing a past build.
- `install-*.sh` — provisioning scripts (see below).
- `INSTALL_STATUS.md`, `SOFTWARE_AUDIT.md`, `USAGE_GUIDE.md` — human-facing per-tool install status, audit, and run examples. `USAGE_GUIDE.md` has worked invocation examples for every package.
- Loose tarballs (`*.tar.gz`, `*.tar.bz2`) and SDKs (`cmake-3.29.3/`, `google-cloud-sdk/`, `VESTA-gtk3/`) are pristine upstream artifacts.

## Provisioning scripts

- `install-system-deps.sh` — `apt install` of the GNU toolchain, MPI, math libs (OpenBLAS/ScaLAPACK/FFTW/HDF5/libxc), Python scientific packages, and X/Qt/GTK runtime libs. Run once on a fresh machine before using the GNU stack.
- `install-oneapi-user.sh` — sudo-less Intel oneAPI install into `~/intel/oneapi` from the offline installer in `src/`.
- `install-oneapi-apt.sh` — sudo/APT alternative installing oneAPI under `/opt/intel/oneapi`.

## Running the science tools

Always load a stack first. MPI codes run under `mpirun -np N`. Common patterns:

```bash
source env/gnu.sh
export OMP_NUM_THREADS=2
mpirun -np 4 pw.x < scf.in > scf.out          # Quantum ESPRESSO
mpirun -np 4 vasp_std > vasp.out              # VASP (needs INCAR/POSCAR/POTCAR/KPOINTS)
wannier90.x -pp seedname && wannier90.x seedname
```

Python tools (BoltzTraP2 `btp2`, `effmass`, `thirdorder_*.py`) live in the venv `venvs/scitools`, which `env/gnu.sh` puts first on `PATH`. `thirdorder` is also exported on `PYTHONPATH`.

VASP smoke test = it starts then exits for a missing `INCAR`; QE/Wannier smoke test = `mpirun -np 2 pw.x < /dev/null` reporting "Parallel version (MPI & OpenMP)". GUI tools (VESTA, FullProf `tfp`/`fpapp`, VS Code) are launched directly, not from a headless terminal.

## Conventions when modifying this tree

- Keep `env/*.sh` the single source of truth; if you install or move a package, update the matching `*_ROOT`/`PATH` export and verify with `ldd $(which <binary>) | grep "not found"`.
- After a build, write or keep the `configure`/`make`/`install` logs under `install-logs/<stack>/`.
- Do not copy runtime binaries/libraries from the old Ubuntu 22.04 disk; rebuild against current system libraries (this is an explicit prior constraint — see `INSTALL_STATUS.md`).
- `p4vasp-master` is Python-2/pygtk legacy and is not runnable on 26.04 without porting; leave it unless asked to port.
