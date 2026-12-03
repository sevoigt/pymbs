[![Documentation Status](https://readthedocs.org/projects/pymbs/badge/?version=latest)](https://pymbs.readthedocs.io/?badge=latest)

# PyMbs - Python Multibody Systems

## About

PyMbs is a tool to generate the equations of motion of holonomic multibody
systems. The equations can be exported to several target languages like Matlab,
Modelica, Python or C/C++. Thus the output of PyMbs is a mathematical model of
the mechanical system which can be simulated by timestep integration.

The description of the mechanical system is text-based (pure Python) but held as
easy and convenient as possible. The user assembles the system from a range of
predefined objects like bodies, joints, loops, sensors etc. Anyway this method
may provoke (typing) errors, especially when modelling more complex systems.
Therefore it is possible to create a visualisation for the mechanical system
from CAD-files or geometric primitives to check the consistency of the model.
It is also possible to manipulate the degrees of freedom interactively.

## Documentation

The documentation for PyMbs can be found at <http://pymbs.readthedocs.org/>.

## Installation

PyMbs is developed using Python 3.14. It will most likely work on other 3.x versions (>= 3.11) too. All dependencies are declared in `pyproject.toml` and are installed automatically by `pip`.
It has been tested and works on Windows 10/11 including WSL, Fedora Linux and Apple Silicon. Prebuilt wheels are provided via GitHub releases. Download the wheel for your Python version and platform and install with pip, e.g.:

```sh
pip install pymbs-0.3.0-cp314-cp314-win_amd64.whl
```

> [!NOTE]
> **PyMbs is not yet available on PyPI.**
> If there is no wheel for your Python version and platform available, you have
> to install PyMbs from source. That involves compiling the `pymbs.symbolics`
> extension, which is written in C++ and ships in the repository. See the
> installation steps below.

### Installing from source

Install PyMbs from a local checkout of the repository. The build system
(scikit-build-core) compiles the C++ `symbolics` extension for you as part of
the install, so a working compiler toolchain (MSVC on Windows, gcc/clang on
Linux/macOS) and CMake are required.

```sh
git clone https://github.com/sevoigt/pymbs
cd pymbs
python -m venv .venv
.venv\Scripts\activate        # Windows
# source .venv/bin/activate   # Linux / macOS
pip install .
```

This compiles `pymbs/symbolics/symbolics.pyd` (or `.so` on Linux/macOS) and
installs the whole package, including the compiled extension, into your venv.

To check your installation and see an example of PyMbs in action, activate your venv and try:

```sh
python examples/rope.py
```

### Development installation

To work on PyMbs itself, install it in editable mode instead:

```sh
pip install -e .
```

The editable build compiles `pymbs/symbolics/symbolics.pyd` (or `.so`) into the
source tree as part of the install. After any change to the C++ sources under
`symbolics/`, rebuild and re-link with:

```sh
pip install -e . --no-build-isolation
```

#### Building with CMake

If you prefer to drive CMake directly (e.g. to build a specific target), the extension is a regular CMake target named `SympyWrapper`. From the repository root:

```sh
cmake -S . -B build -G Ninja
cmake --build build --target SympyWrapper --config Release
```

The compiled module is emitted to `pymbs/symbolics/`. The C++ test executables
are built by the default target; run them with `ctest --test-dir build`.

## Building a wheel

PyMbs builds platform-specific wheels with scikit-build-core: the build
compiles the C++ `symbolics` extension with CMake and embeds the resulting
`symbolics.pyd` / `symbolics.so` / `symbolics.dylib` into the wheel. To build
a wheel for the platform and Python version you are currently using make sure you have the build package installed in your venv:

```sh
pip install build
```

And then build the wheel with:

```sh
python -m build --wheel
```

The wheel is written to `dist/` and is named after the active Python
interpreter, e.g. `pymbs-0.3.0-cp314-cp314-win_amd64.whl`.

> [!NOTE]
> The extension is compiled against the full CPython C-API, so each wheel is
> specific to both the platform and the Python version (e.g.
> `cp314-...-win_amd64`). The extension works only with that specific Python
> version and needs to be recompiled after upgrading to a new Python version.
