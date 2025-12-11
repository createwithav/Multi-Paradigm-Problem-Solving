# Statistics Calculator

This project implements a basic statistics calculator (Mean, Median, Mode) in three different programming languages: C, OCaml, and Python, to demonstrate Procedural, Functional, and Object-Oriented paradigms respectively.

## Requirements

- **C**: GCC Compiler
- **OCaml**: OCaml Compiler (`ocamlc` or `ocamlopt`)
- **Python**: Python 3.x

## Usage

### 1. C (Procedural)

**Compile:**
```bash
gcc -o stats stats.c
```

**Run:**
```bash
./stats 1 2 4 4 5
```

**Sample Output:**
```
Mean: 3.20
Median: 4.00
Mode: 4
```

### 2. OCaml (Functional)

**Compile (Optional):**
```bash
ocamlopt -o stats_ml stats.ml
./stats_ml 1 2 4 4 5
```

**Run (Script Mode):**
```bash
ocaml stats.ml 1 2 4 4 5
```

**Sample Output:**
```
Mean: 3.20
Median: 4.00
Mode: 4
```

> **Note**: Ensure you have OCaml installed on your system.

### 3. Python (Object-Oriented)

**Run:**
```bash
python3 stats_calculator.py 1 2 4 4 5
```

**Sample Output:**
```
Mean: 3.20
Median: 4.00
Mode: 4
```

## Report
See [report.md](report.md) for a comparison of the programming paradigms used in this project.
