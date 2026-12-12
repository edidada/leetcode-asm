#include "test_util.h"

int matrixScore(int **grid, int gridSize, int *gridColSize);

int main(void)
{
    int a0[4] = {0,0,1,1};
    int a1[4] = {1,0,1,0};
    int a2[4] = {1,1,0,0};
    int *g[3] = {a0, a1, a2};
    int cs[1] = {4};
    CHECK_EQ_INT(matrixScore(g, 3, cs), 39);
    int b0[1] = {0};
    int *g2[1] = {b0};
    int cs2[1] = {1};
    CHECK_EQ_INT(matrixScore(g2, 1, cs2), 1);
    puts("861. Score After Flipping Matrix: OK");
    return 0;
}