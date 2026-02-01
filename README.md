# University LogFunk Labs

## Repository Description
This repository contains a comprehensive collection of **Prolog** and **Haskell** solutions developed for the **Logical and Functional Programming** course. The project serves as a collaborative archive of lab exercises, homework assignments, and exam preparation materials.

The codebase covers fundamental and advanced concepts in both paradigms:
- **Prolog**: Knowledge base queries, list manipulation, symbolic computation (differentiation/simplification), constraint logic programming, and binary tree operations.
- **Haskell**: Functional patterns, list comprehensions, cryptographic puzzles, custom data types (Binary Trees, Complex Numbers), and algorithmic implementations (primes, sorting).

## Folder Structure Overview
The repository is organized by laboratory sessions and exam preparation folders:

- **Root**: Contains playground files.
- **`lab1/`**: Introductory Prolog exercises focusing on lists, recursion, and simple logic puzzles.
- **`lab2/`**: Advanced Prolog tasks involving symbolic math, custom sorting strategies, and tree structures.
- **`lab3/`**: Introductory Haskell exercises (Fibonacci, primes, palindromes).
- **`lab4/`**: Comprehensive Haskell problem sets (string manipulation, simulations, math precision, custom types).
- **`kollokvium/`**: Practice files for exams, featuring mixed problems and specific scenarios (e.g., gears simulation).

---

## File Descriptions

Below is a detailed breakdown of the key source files and the specific problems they solve.

### Root Directory
- **`pl1.pl`**: A Prolog playground file containing basic `ancestor/2` relationships and a recursive `list_length/2` implementation.

### Laboratory 1 (`lab1/`)
*Focus: Prolog Lists & Logic Puzzles*

- **`f1.pl`**: Implements `osszead/3` to calculate the sum of list elements using an accumulator.
- **`f2.pl`**: Implements `kszor/3`, which duplicates every element of a list `K` times.
- **`f3.pl`**: Implements `general/3` to generate a list of integers within a specific range `[A, B]`.
- **`f4.pl`**: Implements `invertal/3` to reverse a list using tail recursion.
- **`f5.pl`**: Implements `torolk/3` to remove every `K`-th element from a list.
- **`f6.pl`**: Implements `kompakt/2`, a **Run-Length Encoding (RLE)** algorithm that compresses sequences of identical elements (e.g., `[a,a,b]` → `[[a,2], b]`).
- **`f7.pl`**: Solves the classic **Cryptarithmetic puzzle** `SEND + MORE = MONEY` using logic constraints.
- **`f8.pl`**: Contains predicates to query a movie database, checking for actors in specific years or identifying co-stars.
- **`movies.pl`**: A large Prolog knowledge base (facts) containing data on movies, actors, and directors used by `f8.pl`.

### Laboratory 2 (`lab2/`)
*Focus: Symbolic Computation & Trees*

- **`f1.pl`**: Implements a **Symbolic Differentiator** `der/2` that can calculate derivatives of mathematical expressions (sin, cos, exp, polynomials).
- **`f2.pl`**: Implements `egysz/2` for **Symbolic Simplification**, reducing algebraic expressions (e.g., `X*1` → `X`, `X+0` → `X`).
- **`f3.pl`**: Implements `hosszRendez/2` to sort a list of lists based on the length of their sub-lists.
- **`f4.pl`**: Advanced logic for the movie database, finding "good partners" (actors who worked together multiple times) and ranking "favorite" actors.
- **`f5.pl`**: Implements **Binary Tree operations**, including leaf counting (`levelek/2`) and tree traversals (Preorder, Inorder, Postorder).
- **`movies.pl`**: Shared knowledge base for movie queries.

### Laboratory 3 (`lab3/`)
*Focus: Basic Haskell Functions*

- **`funk1.hs`**: A collection of introductory functions:
    - `fib`: Fibonacci sequence calculation.
    - `maxi2`: Finds the two largest elements in a list.
    - `merge`: Merges two sorted lists.
    - `palindrom`: Checks if a list is a palindrome.
    - `torolK`: Deletes every `K`-th element.
    - `kompakt`: Run-Length Encoding in Haskell.
    - `szita`: Sieve of Eratosthenes for generating prime numbers.

### Laboratory 4 (`lab4/`)
*Focus: Advanced Haskell & Data Types*

- **`funk2.hs`**: A rich collection of advanced solutions:
    - **String Encoding**: Implements a grid-shuffling encryption algorithm.
    - **Old Phone Keypad**: Simulates typing on an old T9 mobile keypad (`oldPhone`, `abrazolhato`).
    - **Math Precision**: Calculates machine epsilon for the system.
    - **Logarithm**: Approximates `ln(x)` using Taylor series expansions.
    - **Binary Search Tree**: Defines a `BinFa` type with insertion (`beszur`), deletion (`torol`), and list-to-tree conversion (`listabol`).
    - **Complex Numbers**: Defines a `C` type with a custom `Show`, `Num`, and `Fractional` instance for complex arithmetic.


## License & Academic Integrity

This project is a collection of coursework assignments for a university Logical and Functional Programming course.

**Strictly No Plagiarism:**

- This code is provided for educational and portfolio purposes only.
- Current students strictly cannot use this code for their own assignments. Plagiarism is a serious academic offense.
- You may view and learn from the implementations, but copying or submitting this code as your own work is strictly prohibited.
- This repository is open-access for visibility, but no license for commercial use or modification is granted.