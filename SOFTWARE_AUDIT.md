# Software Audit for Ubuntu 26.04

Date: 2026-06-30

## How to Load the GNU Environment

```bash
source /home/shahi/software/env/gnu.sh
```

This sets the GNU compiler/MPI stack, scientific library paths, Python tools, VASP tools, WIEN2k variables, and the major executable paths under `/home/shahi/software/gnu`.

## GNU Folder Status

| Software | Status | Notes |
| --- | --- | --- |
| OpenMPI 5.0.6 | OK | `mpirun` and `mpifort` found from `/home/shahi/software/gnu/openmpi-5.0.6/bin`. |
| OpenBLAS 0.3.28 | OK | Used through `OPENBLAS_ROOT=/home/shahi/software/gnu/OpenBLAS-0.3.28/openblas`. |
| FFTW 3.3.10 | OK | GNU environment exports include/library paths. |
| HDF5 1.14.5 | OK | GNU environment exports include/library paths. System `hdf5-tools` also installed. |
| libxc 7.0.0 | OK | GNU environment exports include/library paths. |
| ELPA 2024.05.001 | OK | GNU environment exports include/library paths. |
| Quantum ESPRESSO 7.5 | OK | `pw.x` MPI smoke test works with 2 MPI processes. |
| Quantum ESPRESSO 7.4 / GIPAW | OK | Fixed path to `/home/shahi/software/gnu/q-e-qe-7.4/qe/bin`; `gipaw.x` and `pw.x` found. |
| VASP 6.5.1 (GNU) | OK | GNU/gfortran+OpenMPI build in `gnu/VASP/VASP/vasp.6.5.1/bin`; `ldd` clean under `env/gnu.sh`; links `libgfortran`/OpenMPI/OpenBLAS/FFTW. |
| VASP 6.5.1 (Intel) | OK | ifx+MKL+Intel MPI build in `intel/VASP/vasp.6.5.1/bin`; `ldd` clean under `env/intel-oneapi.sh`; links MKL/Intel MPI. Built from `gnu/VASP/VASP/vasp.6.5.1/build-intel`. |
| VASP 6.4.2 | Present | Older `gnu/VASP/vasp.6.4.2` tree retained; not referenced by the environment scripts. |
| Wannier90 | OK | `wannier90.x` found. |
| WannierTools | OK | `wt.x` found; `ldd` has no missing libraries. |
| VASPKIT 1.5.1 | OK | `vaspkit -help` works; `~/.vaspkit` paths repaired. |
| Atomkit 0.9.0 | OK | Corrected environment path to `atomkit.0.9.0/bin`; help output works. |
| WIEN2k | OK | `x_lapw -h` works; `WIENROOT` and `SCRATCH` set. |
| FullProf Suite | OK | `tfp` and `_internal/fp2k` found; `ldd` clean. |
| FullProf App `.deb` | OK | Installed as package `fpapp`; executable is `/opt/fpapp/fpapp`. |
| ShengBTE | OK | Installed missing `libsymspg2`/`libsymspg-dev`; `ShengBTE` now has clean `ldd`. |
| thirdorder | OK | Patched header include for Ubuntu 26.04 spglib, rebuilt `thirdorder_core`, and added `PYTHONPATH`. |
| DFT-D3 | OK | `dftd3` found from `/home/shahi/software/gnu/dftd3_install`; `ldd` clean. |
| BoltzTraP2 | OK | Installed in `/home/shahi/software/venvs/scitools`; optional `vtk`, `pyfftw`, and `pyvtk` installed. |
| effmass | OK | Installed in `/home/shahi/software/venvs/scitools`. |
| VS Code `.deb` | OK | Installed as package `code`. |
| LM Studio `.deb` | OK | Installed as package `lm-studio`. |
| p4vasp-master | Legacy / not runnable | Source is Python 2/pygtk-era code. Ubuntu 26.04 has no `python2`, `python-dev`, or `python-glade2` candidate packages. Test fails with Python 2 `print` syntax. It needs porting or a legacy container/VM. |

## Other Old Ubuntu 22.04 Software Checked

The old disk at `/run/media/shahi/45164bc3-9bd7-4358-a9c0-9991e852f8c8` was checked for `/home/shahi/software`, apt history, and old package status.

Installed from the old apt history where clean Ubuntu 26.04 packages were available:

```text
texlive-xetex texlive-latex-extra texlive-fonts-recommended texlive-science
texlive-publishers pandoc tmux nodejs npm curl apt-transport-https
ca-certificates gnupg hdf5-tools hdf5-helpers libhdf5-dev libnetcdf-dev
gawk gnuplot default-jre default-jre-headless libosmesa6 libgl1
libglu1-mesa meson python3-scipy python3-matplotlib python3-pyparsing
gemmi imagemagick ghostscript evince
```

Top-level old software checks:

| Software | Status | Notes |
| --- | --- | --- |
| VESTA | OK | `/home/shahi/software/VESTA-gtk3/VESTA` has clean `ldd`. It is GUI software, so it was not launched persistently from the terminal. |
| CMake 3.29.3 | OK | `/home/shahi/software/cmake-3.29.3/bin/cmake --version` works. |
| Google Cloud SDK | OK | `/home/shahi/software/google-cloud-sdk/bin/gcloud --version` works. |

Old third-party/home-folder tools seen on the old disk but not reinstalled here:

```text
anaconda3, .nvm, .bun, .nanolabo, Hubstaff, antigravity, LabVIEW
```

These need their current upstream installers or licenses. I did not copy binaries from the old system.

## Verification Commands Run

```bash
sudo apt-get check
source /home/shahi/software/env/gnu.sh
mpirun --allow-run-as-root -np 2 pw.x < /dev/null
ldd /home/shahi/software/gnu/VASP/VASP/vasp.6.5.1/bin/vasp_std
ldd /home/shahi/software/gnu/ShengBTE-v1.5.1-9e10333/ShengBTE/ShengBTE
ldd /home/shahi/software/gnu/wanniertools/bin/wt.x
btp2 --help
python -c "import BoltzTraP2, effmass, thirdorder_core, vtk, pyfftw, pyvtk"
vaspkit -help
atomkit -h
x_lapw -h
```

## Intel oneAPI Environment

The Intel oneAPI stack remains available with:

```bash
source /home/shahi/software/env/intel-oneapi.sh
```

That environment uses Intel compilers, Intel MPI, and MKL. Quantum ESPRESSO 7.5 was built and verified in `/home/shahi/software/intel/prefix`.
