#include <stdio.h>

#define SIZE 5
#define SEED 12345
#define GENERATIONS 20

// XOR shift pseudo-random.
unsigned int xorShiftRand() {
  static unsigned int x = SEED;
  x ^= x << 13;
  x ^= x >> 17;
  x ^= x << 5;
  return x;
}

void generateStep(int grid[SIZE][SIZE], int nextGrid[SIZE][SIZE]) {

  for (int r = 0; r < SIZE; r++) {
    for (int c = 0; c < SIZE; c++) {

      // Count the neighbors.
      int neighbors = 0;
      for (int i = -1; i <= 1; i++) {
        for (int j = -1; j <= 1; j++) {

          // don't count self as neighbor.
          if (i == 0 && j == 0) {
            continue;
          }

          int nr = r + i;
          int nc = c + j;

          // Check bounds.
          if (nr >= 0 && nr < SIZE && nc >= 0 && nc < SIZE) {
            neighbors += grid[nr][nc];
          }
        }
      }

      // Apply Conway's rules on next grid.
      if (grid[r][c] == 1) {
        if (neighbors == 2 || neighbors == 3) {
          nextGrid[r][c] = 1;
        } else {
          nextGrid[r][c] = 0;
        }
      } else {
        if (neighbors == 3) {
          nextGrid[r][c] = 1;
        } else {
          nextGrid[r][c] = 0;
        }
      }
    }
  }

  // Update grid to nextGrid.
  for (int r = 0; r < SIZE; r++) {
    for (int c = 0; c < SIZE; c++) {
      grid[r][c] = nextGrid[r][c];
    }
  }
}

int main() {

  // 2D arrays to store the grid.
  int grid[SIZE][SIZE];
  int nextGrid[SIZE][SIZE];

  // Fill grid with pseudo-random 1s & 0s.
  for (int r = 0; r < SIZE; r++) {
    for (int c = 0; c < SIZE; c++) {
      grid[r][c] = xorShiftRand() % 2;
    }
  }

  // Run generations
  for (int gen = 0; gen < GENERATIONS; gen++) {
    printf("Generation %d:\n", gen + 1);

    // Print generation.
    for (int r = 0; r < SIZE; r++) {
      for (int c = 0; c < SIZE; c++) {
        if (grid[r][c] == 1) {
          printf("O ");
        } else {
          printf(". ");
        }
      }
      printf("\n");
    }
    printf("\n");

    // Calculate next generation.
    generateStep(grid, nextGrid);
  }

  return 0;
}
