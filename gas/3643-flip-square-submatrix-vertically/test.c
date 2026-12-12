#include "test_util.h"

int **flipSubmatrixVertically(int **grid, int gridSize, int *gridColSize, int x, int y, int k);

int main(void)
{
    int r0[] = {1, 2, 3, 4};
    int r1[] = {5, 6, 7, 8};
    int r2[] = {9, 10, 11, 12};
    int r3[] = {13, 14, 15, 16};
    int *g1[] = {r0, r1, r2, r3};
    int c1[] = {4, 4, 4, 4};
    int w1[4][4] = {{1, 2, 3, 4}, {13, 14, 15, 8}, {9, 10, 11, 12}, {5, 6, 7, 16}};
    int i, j;

    int s0[] = {3, 4, 2, 3};
    int s1[] = {2, 3, 4, 2};
    int *g2[] = {s0, s1};
    int c2[] = {4, 4};
    int w2[2][4] = {{3, 4, 4, 2}, {2, 3, 2, 3}};

    int **res = flipSubmatrixVertically(g1, 4, c1, 1, 0, 3);
    for (i = 0; i < 4; i++) {
        for (j = 0; j < 4; j++) {
            CHECK_EQ_INT(res[i][j], w1[i][j]);
        }
    }

    res = flipSubmatrixVertically(g2, 2, c2, 0, 2, 2);
    for (i = 0; i < 2; i++) {
        for (j = 0; j < 4; j++) {
            CHECK_EQ_INT(res[i][j], w2[i][j]);
        }
    }

    puts("3643. Flip Square Submatrix Vertically: OK");
    return 0;
}
