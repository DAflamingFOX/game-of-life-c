# Game of Life

This repository is an implementation of [Conway's Game of Life](https://en.wikipedia.org/wiki/Conway%27s_Game_of_Life) written in C.

This project is meant to be a base-line implementation before writing the same program in x86-64 assembly, you can see that code [here](https://github.com/daflamingfox/game-of-life-asm). That means that this code is just quick and dirty C code, not optimized or efficient.

## Build Instructions

Assuming `gcc` is on your `PATH`, you can run:

```bash
gcc main.c -o game-of-life
```

The executable will be generated as `./game-of-life`

Additionally, x86-64 assembly code can be generated for comparison with the [handwritten x86-64 assembly](https://github.com/daflamingfox/game-of-life-asm) as such:

```bash
gcc -S -masm=intel -Og main.c -o main.s
```

This will produce the `./main.s` file.

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.