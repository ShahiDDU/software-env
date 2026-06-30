# Software Usage Guide

This machine has two separate scientific software environments:

- GNU/OpenMPI environment
- Intel oneAPI/Intel MPI/MKL environment

Do not load both at the same time. Always clean the current environment before switching.

Full install/audit details are in:

```bash
/home/shahi/software/SOFTWARE_AUDIT.md
```

## 1. Clean Current Environment

Run this before changing between GNU and Intel:

```bash
source /home/shahi/software/env/clean.sh
```

## 2. Use GNU Environment

Load GNU/OpenMPI tools:

```bash
source /home/shahi/software/env/gnu.sh
```

Check compilers and MPI:

```bash
which gcc
which gfortran
which mpirun
which mpifort
mpirun --version
```

Check Quantum ESPRESSO:

```bash
which pw.x
mpirun -np 2 pw.x < input.in > output.out
```

Quick parallel test:

```bash
mpirun -np 2 pw.x < /dev/null
```

It should show:

```text
Parallel version (MPI & OpenMP)
Number of MPI processes: 2
```

## 3. Use Intel oneAPI Environment

Load Intel oneAPI tools:

```bash
source /home/shahi/software/env/intel-oneapi.sh
```

Check compilers and MPI:

```bash
which ifx
which icx
which mpiifx
which mpirun
echo $MKLROOT
```

Check Quantum ESPRESSO Intel build:

```bash
which pw.x
ldd $(which pw.x) | grep -E "mkl|mpi|fftw|hdf5|xc"
```

Run QE with Intel MPI:

```bash
mpirun -np 2 pw.x < input.in > output.out
```

Quick parallel test:

```bash
mpirun -np 2 pw.x < /dev/null
```

It should show:

```text
Parallel version (MPI & OpenMP)
Number of MPI processes: 2
```

## 4. Quantum ESPRESSO

GNU QE path:

```bash
/home/shahi/software/gnu/QE7.5/bin
```

Intel QE path:

```bash
/home/shahi/software/intel/prefix/bin
```

Common executables:

```bash
pw.x
ph.x
pp.x
dos.x
bands.x
projwfc.x
q2r.x
matdyn.x
dynmat.x
pw2wannier90.x
```

Example run:

```bash
source /home/shahi/software/env/gnu.sh
mpirun -np 4 pw.x < scf.in > scf.out
```

Intel example:

```bash
source /home/shahi/software/env/intel-oneapi.sh
mpirun -np 4 pw.x < scf.in > scf.out
```

For OpenMP control:

```bash
export OMP_NUM_THREADS=2
mpirun -np 4 pw.x < scf.in > scf.out
```

## 5. Wannier90

GNU environment:

```bash
source /home/shahi/software/env/gnu.sh
which wannier90.x
wannier90.x -h
```

Typical run:

```bash
wannier90.x seedname
```

Preprocessing:

```bash
wannier90.x -pp seedname
```

QE to Wannier90 workflow usually uses:

```bash
pw2wannier90.x < pw2wan.in > pw2wan.out
wannier90.x seedname
```

## 6. VASP

The active VASP is **6.5.1**, built separately for each stack. After loading a
stack, `vasp_std`/`vasp_gam`/`vasp_ncl` are on `PATH` — just call them by name.

GNU environment (GNU/gfortran + OpenMPI + OpenBLAS build):

```bash
source /home/shahi/software/env/gnu.sh
which vasp_std   # /home/shahi/software/gnu/VASP/VASP/vasp.6.5.1/bin/vasp_std
mpirun -np 4 vasp_std > vasp.out
```

Intel environment (ifx + MKL + Intel MPI build):

```bash
source /home/shahi/software/env/intel-oneapi.sh
which vasp_std   # /home/shahi/software/intel/VASP/vasp.6.5.1/bin/vasp_std
mpirun -np 4 vasp_std > vasp.out
```

GNU binary directory:

```bash
/home/shahi/software/gnu/VASP/VASP/vasp.6.5.1/bin/{vasp_std,vasp_gam,vasp_ncl}
```

Intel binary directory:

```bash
/home/shahi/software/intel/VASP/vasp.6.5.1/bin/{vasp_std,vasp_gam,vasp_ncl}
```

Do not run the GNU binary under the Intel environment or vice versa — each
links only its own runtime (the GNU build needs `libgfortran`/OpenMPI, the
Intel build needs MKL/`libintlc`/Intel MPI). Always load the matching stack
first. An older `vasp.6.4.2` tree also exists under `gnu/VASP/` but 6.5.1 is
what the environment scripts use.

Required files in the working directory:

```text
INCAR
POSCAR
POTCAR
KPOINTS
```

PAW potential directories:

```bash
/home/shahi/software/gnu/VASP/potpaw_PBE.64
/home/shahi/software/gnu/VASP/potpaw_LDA.64
```

## 7. VASPkit

GNU environment:

```bash
source /home/shahi/software/env/gnu.sh
vaspkit -help
```

VASPkit config:

```bash
/home/shahi/.vaspkit
```

Example:

```bash
vaspkit
```

Command-line example:

```bash
vaspkit -task 102
```

## 8. WIEN2k

GNU environment:

```bash
source /home/shahi/software/env/gnu.sh
```

Important variables are set automatically:

```bash
echo $WIENROOT
echo $SCRATCH
```

Expected values:

```bash
/home/shahi/software/gnu/WIEN2k
/home/shahi/scratch/wien2k
```

Check WIEN2k:

```bash
x_lapw -h
```

Typical WIEN2k workflow:

```bash
init_lapw
run_lapw
```

Parallel WIEN2k requires a `.machines` file in the case directory.

Example:

```bash
run_lapw -p
```

## 9. FullProf

GNU environment:

```bash
source /home/shahi/software/env/gnu.sh
```

Check available files:

```bash
ls /home/shahi/software/gnu/FullProf_Suite
which tfp
tfp
```

The packaged FullProf app is installed at:

```bash
/opt/fpapp/fpapp
```

## 10. VESTA

VESTA is installed under:

```bash
/home/shahi/software/VESTA-gtk3
```

Try:

```bash
/home/shahi/software/VESTA-gtk3/VESTA
```

If the command name differs:

```bash
find /home/shahi/software/VESTA-gtk3 -maxdepth 2 -type f -perm -111
```

## 11. BoltzTraP2 and Python Tools

GNU environment:

```bash
source /home/shahi/software/env/gnu.sh
```

Check Python:

```bash
which python
which btp2
which effmass
btp2 --help
```

BoltzTraP2 source:

```bash
/home/shahi/software/gnu/BoltzTraP2
```

Effmass source:

```bash
/home/shahi/software/gnu/effmass
```

The Python tools are installed in this local virtual environment:

```bash
/home/shahi/software/venvs/scitools
```

Installed Python packages include:

```text
BoltzTraP2, effmass, vtk, pyvtk, pyfftw
```

## 12. ShengBTE and thirdorder

GNU environment:

```bash
source /home/shahi/software/env/gnu.sh
```

Locations:

```bash
/home/shahi/software/gnu/ShengBTE-v1.5.1-9e10333
/home/shahi/software/gnu/thirdorder-v1.1.3-5b1d904
```

Check executables:

```bash
which ShengBTE
which thirdorder_vasp.py
which thirdorder_espresso.py
thirdorder_vasp.py
```

Example thirdorder VASP workflow:

```bash
thirdorder_vasp.py sow 4 4 4 -3
find job* -name vasprun.xml | sort -n | thirdorder_vasp.py reap 4 4 4 -3
```

DFT-D3 and Atomkit are also available in the GNU environment:

```bash
which dftd3
which atomkit
dftd3
atomkit -h
```

## 13. p4vasp Legacy Note

The old `p4vasp-master` source is present at:

```bash
/home/shahi/software/gnu/p4vasp-master
```

It is not runnable on Ubuntu 26.04 without porting because it uses Python 2 syntax and old pygtk packages that no longer exist in the 26.04 repositories. Use a legacy Ubuntu 22.04 container/VM or port the source to Python 3 before using it.

## 14. Other Tools from the Old System

These commands were installed or verified from the old Ubuntu 22.04 usage history:

```bash
gnuplot --version
pandoc --version
xelatex --version
h5dump -V
node --version
npm --version
tmux -V
java --version
/home/shahi/software/cmake-3.29.3/bin/cmake --version
/home/shahi/software/google-cloud-sdk/bin/gcloud --version
```

## 15. Switching Between Environments

From GNU to Intel:

```bash
source /home/shahi/software/env/clean.sh
source /home/shahi/software/env/intel-oneapi.sh
```

From Intel to GNU:

```bash
source /home/shahi/software/env/clean.sh
source /home/shahi/software/env/gnu.sh
```

Confirm active environment:

```bash
echo $SOFTWARE_ENV
which mpirun
which pw.x
```

## 16. Troubleshooting

Check missing libraries:

```bash
ldd $(which pw.x) | grep "not found"
```

Check MPI:

```bash
mpirun -np 2 hostname
```

Check OpenMP thread count:

```bash
echo $OMP_NUM_THREADS
```

Set a smaller thread count if programs use too many cores:

```bash
export OMP_NUM_THREADS=2
```

Check disk space:

```bash
df -h /home
```

Check install logs:

```bash
ls /home/shahi/software/install-logs/gnu
ls /home/shahi/software/install-logs/intel
```

## 17. Recommended Daily Workflow

GNU workflow:

```bash
source /home/shahi/software/env/clean.sh
source /home/shahi/software/env/gnu.sh
export OMP_NUM_THREADS=2
mpirun -np 4 pw.x < scf.in > scf.out
```

Intel workflow:

```bash
source /home/shahi/software/env/clean.sh
source /home/shahi/software/env/intel-oneapi.sh
export OMP_NUM_THREADS=2
mpirun -np 4 pw.x < scf.in > scf.out
```

For reproducibility, record the environment in every project:

```bash
echo $SOFTWARE_ENV > environment-used.txt
which pw.x >> environment-used.txt
mpirun --version >> environment-used.txt
```
