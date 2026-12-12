#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int minMoves(char **grid, int gridSize, int *gridColSize);

int main(void)
{
    char *g1[] = {"A..", ".A.", "..."};
    int c1[] = {3, 3, 3};
    CHECK_EQ_INT(minMoves(g1, 3, c1), 2);

    char *g2[] = {".#...", ".#.#.", ".#.#.", "...#."};
    int c2[] = {5, 5, 5, 5};
    CHECK_EQ_INT(minMoves(g2, 4, c2), 13);

    char *g3[] = {"...", "..."};
    int c3[] = {3, 3};
    CHECK_EQ_INT(minMoves(g3, 2, c3), 3);

    char *g4[] = {"A.A"};
    int c4[] = {3};
    CHECK_EQ_INT(minMoves(g4, 1, c4), 0);

    char *g5[] = {"...", "###", "..."};
    int c5[] = {3, 3, 3};
    CHECK_EQ_INT(minMoves(g5, 3, c5), -1);

    char *g6[] = {"."};
    int c6[] = {1};
    CHECK_EQ_INT(minMoves(g6, 1, c6), 0);

    puts("3552. Grid Teleportation Traversal: OK");
    return 0;
}
