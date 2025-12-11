# Comparative Report on Programming Paradigms

## Introduction
This report compares the implementation of a basic statistics calculator (Mean, Median, Mode) across three programming paradigms: Procedural (C), Functional (OCaml), and Object-Oriented (Python).

## Procedural Approach: C
The procedural implementation in C focused on explicit memory management and step-by-step execution.
- **Challenges**: Manual memory allocation (`malloc`, `free`) and the lack of built-in high-level abstractions for sorting and hash maps (for mode calculation) required implementing these algorithms from scratch or using lower-level logic.
- **Key Differences**: The code is more verbose and requires careful handling of array pointers and sizes. State is mutable, and functions operate directly on the data passed to them.

## Functional Approach: OCaml
The functional implementation in OCaml emphasized immutability and the use of higher-order functions.
- **Challenges**: Thinking in terms of recursion and fold operations instead of loops was a shift. The initial implementation for mode was slightly complex without mutable state, but using maps (with `Map` module or recursion) offered a clean solution. I provided a recursive solution to avoid external dependencies or complex module setups for a simple script.
- **Key Differences**: The code is concise and declarative. Variables are immutable by default, and the focus is on "what" to compute rather than "how" to compute it step-by-step. Type inference reduced the need for explicit type declarations.

## Object-Oriented Approach: Python
The object-oriented implementation in Python encapsulated state and behavior within a class.
- **Challenges**: There were minimal challenges due to Python's rich standard library. The main design decision was how to structure the class to ensure proper encapsulation.
- **Key Differences**: The `StatisticsCalculator` class bundles the data (`self.data`) with the methods that operate on it. This paradigm promotes modularity and reusability. Python's built-in `sorted` and dictionaries simplified the logic significantly compared to C.

## Conclusion
Each paradigm offers distinct advantages. C provides fine-grained control over resources. OCaml offers safety and expressiveness through immutability and strong typing. Python provides ease of use and rapid development through high-level abstractions and encapsulation. The choice of paradigm depends on the specific requirements of the project, such as performance, safety, or development speed.
