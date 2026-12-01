# Advent of Code 2026

Haskell starter for [Advent of Code 2026](https://adventofcode.com/2026), based on the runner and utilities from [the 2025 repo](https://github.com/aaron-propeller/advent-of-code-2025).

**AI usage:** AI assisted with project setup and tooling, not daily puzzle solutions.

## Requirements

- GHC 9.4.7 or newer
- Cabal 3.12 or newer
- `git-crypt` (on macOS: `brew install git-crypt`)
- `ghcid` (optional, for auto-reload: `cabal install ghcid`)

## Quick start

```sh
# On a fresh clone, unlock personal inputs with your recovery key first:
git-crypt unlock ~/.config/git-crypt/advent-of-code-2026.key

cabal update
cabal build

# Add the puzzle's sample and your personal input first:
# inputs/day01/sample.txt
# inputs/day01/input.txt

./aoc run 1 sample       # Run only the sample
./aoc run 1              # Run sample and personal input, with timing
./aoc day 1 sample       # Auto-reload the sample with ghcid
./aoc run 1 path/to.txt  # Run a custom input file
./aoc install            # Install the executable to bin/aoc
```

Equivalent Cabal command: `cabal run aoc -- 1 sample`.
Run commands from the repository root so input paths resolve correctly.

## Blank slate

Days **01–12** are scaffolded, matching the 2025 structure. Every `partA` and
`partB` is a TODO returning `0`; those values are placeholders, not solutions.
All sample and expected-result files start empty. No 2025 solutions, puzzle
inputs, answers, or day-specific solver scripts are included.

For each day:

1. Put the example input in `inputs/dayXX/sample.txt`.
2. Put your personal puzzle input in `inputs/dayXX/input.txt`.
3. Add expected sample answers to `inputs/dayXX/expected.txt`: part A on the
   first line and part B on the second. One line validates only part A; an
   empty file skips validation. Do not add labels or blank lines between answers.
4. Implement `partA` and `partB` in `src/AoCDays/DayXX.hs`.
5. Run `./aoc day XX sample` while working, then `./aoc run XX` for both inputs.

Day numbers accept either `1` or `01`. To add more days, create a module and
input directory, then register the module in `aoc2026.cabal` and
`src/AoCRunner/AoCRegistry.hs`.

## Structure

```text
aoc                     Shell helper for run/watch/install
aoc2026.cabal            Cabal executable configuration
inputs/day01–day12/      git-crypt-encrypted input, sample, and expected .txt files
src/Main.hs             Command-line entry point
src/AoCDays/             Blank day modules exporting partA and partB
src/AoCRunner/           CLI, file loading, sample validation, timing, display
src/AoCUtils/            Reusable grid, list, parsing, range, and tuple helpers
```

## Input privacy

**Every `.txt` file under `inputs/` is tracked and encrypted with git-crypt**,
including `input.txt`, `sample.txt`, and `expected.txt`. The `.gitattributes`
rule applies automatically to existing and future input directories. Source
code and documentation remain unencrypted; do not copy puzzle data into them.

This working copy is already initialized and unlocked: inputs are readable on
disk, while Git stores encrypted content. After cloning on another machine:

```sh
brew install git-crypt  # macOS, if needed
git-crypt unlock ~/.config/git-crypt/advent-of-code-2026.key
git-crypt status
```

The recovery key for this setup is stored **outside the repository** at
`~/.config/git-crypt/advent-of-code-2026.key` with owner-only permissions. Back
it up in a password manager or another secure location, and transfer it securely
when setting up another machine. The repository alone cannot recover lost keys.
Do not commit the key; common exported-key filenames are git-ignored as a safeguard.
Do not run `git-crypt init` on a clone—unlock it with the existing key instead.
