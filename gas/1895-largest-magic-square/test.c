#include "test_util.h"

int largestMagicSquare(int **grid, int gridSize, int *gridColSize);

int main(void)
{
    int r1[4][5] = {{7, 1, 4, 5, 6}, {2, 5, 1, 6, 4}, {1, 5, 4, 3, 2}, {1, 2, 7, 3, 4}};
    int *g1[4] = {r1[0], r1[1], r1[2], r1[3]};
    int c1 = 5;
    CHECK_EQ_INT(largestMagicSquare(g1, 4, &c1), 3);

    int r2[3][3] = {{5, 1, 3}, {1, 4, 3}, {3, 3, 3}};
    int *g2[3] = {r2[0], r2[1], r2[2]};
    int c2 = 3;
    CHECK_EQ_INT(largestMagicSquare(g2, 3, &c2), 1);

    puts("1895. Largest Magic Square: OK");
    return 0;
}
