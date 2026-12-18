# vdrills

Learn V by fixing small programs.

`vdrills` is a rustlings-style course for the [V language](https://vlang.io): 82 short
exercises, grouped by topic, each one a tiny program that does not work yet. You fix
it, save, and `vdrills` checks it and moves you to the next one.

## Requirements

- [V](https://github.com/vlang/v) 0.5.x

On Windows, if V was built from source (so it has no bundled SQLite), run
`v run <VROOT>/vlib/db/sqlite/install_thirdparty_sqlite.vsh` once before the SQLite track.

## Quick start

```sh
git clone https://github.com/metif12/vdrills
cd vdrills
v build -o vdrills src

# put ./vdrills somewhere on your PATH, or call it by path
vdrills init ~/v-course
cd ~/v-course
vdrills run
```

`vdrills run` compiles and runs the next unfinished exercise. When it fails, fix the
exercise file and run it again.

## Commands

| Command | What it does |
| --- | --- |
| `vdrills` | Show progress and the next exercise |
| `vdrills run [exercise]` | Check the next (or named) exercise |
| `vdrills watch [exercise]` | Re-check automatically when the file changes |
| `vdrills hint [exercise]` | Show a hint |
| `vdrills list` | List every exercise and its status |
| `vdrills verify` | Check every remaining exercise |
| `vdrills reset [exercise]` | Restore the original exercise file(s) |
| `vdrills init [dir]` | Copy the course into a directory |

Exercise names can be abbreviated as long as the prefix is unambiguous, e.g.
`vdrills run variables1`.

Colored output is disabled automatically when `NO_COLOR` is set (see
[no-color.org](https://no-color.org)) or when the terminal does not support
colors.

## How an exercise works

Every exercise ends with this line:

```v
// I AM NOT DONE
```

Remove it once the program compiles, runs and does what the comments ask. `vdrills`
will not accept an exercise while the marker is still there.

Progress is stored in `.vdrills/state.json` in the course directory. `vdrills reset`
restores the original file from `.vdrills/originals/`.

## Curriculum

The exercises go from the very basics to V-specific features:

- intro, variables, functions, `if`
- primitives, fixed arrays, vectors, maps, structs
- enums and sum types, strings, modules, options and results
- generics, interfaces, closures, iteration, `match`
- testing, concurrency (spawn, channels, shared/lock), JSON
- comptime, memory/pointers, C interop
- datatypes, encoding, crypto, regex, SQLite, time
- math, sorting, hashing, compression, TOML, UTF-8
- four capstone quizzes

## Contributing

1. Add the exercise under `exercises/<track>/` and its solved version under
   `solutions/<track>/` (mirror the same path).
2. Add an entry to `info.json`: `name`, `path`, `mode` (`run` or `test`) and `hint`.
3. The exercise must **fail as given** and the solution must **pass**:

   ```sh
   v run tools/validate.v
   ```

4. Format and test everything:

   ```sh
   v fmt -w src tools
   v test src
   ```

## Credits

Inspired by [rustlings](https://github.com/rust-lang/rustlings) (MIT).

## License

MIT - see [LICENSE](LICENSE).
