#include "test_util.h"

int numMagicSquaresInside(int **grid, int gridSize, int *gridColSize);

int main(void)
{
    int a0[4] = {4,3,8,4};
    int a1[4] = {9,5,1,9};
    int a2[4] = {2,7,6,2};
    int *g1[3] = {a0, a1, a2};
    int cs[1] = {4};
    CHECK_EQ_INT(numMagicSquaresInside(g1, 3, cs), 1);

    int b0[3] = {1,2,3};
    int b1[3] = {4,5,6};
    int b2[3] = {7,8,9};
    int *g2[3] = {b0, b1, b2};
    int cs2[1] = {3};
    CHECK_EQ_INT(numMagicSquaresInside(g2, 3, cs2), 0);

    int c0[3] = {4,3,8};
    int c1[3] = {9,5,1};
    int c2[3] = {2,7,6};
    int *g3[3] = {c0, c1, c2};
    CHECK_EQ_INT(numMagicSquaresInside(g3, 3, cs2), 1);
    puts("840. Magic Squares In Grid: OK");
    return 0;
}