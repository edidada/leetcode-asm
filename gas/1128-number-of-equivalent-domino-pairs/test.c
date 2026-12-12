#include <stdbool.h>
#include "test_util.h"

int numEquivDominoPairs(int **dominoes, int dominoesSize, int *dominoesColSize);

int main(void)
{
    int d0[2] = {1, 2};
    int d1[2] = {2, 1};
    int d2[2] = {3, 4};
    int d3[2] = {5, 6};
    int *dm[4] = {d0, d1, d2, d3};
    int cs[4] = {2, 2, 2, 2};
    CHECK_EQ_INT(numEquivDominoPairs(dm, 4, cs), 1);

    int e0[2] = {1, 2};
    int e1[2] = {1, 2};
    int e2[2] = {1, 1};
    int e3[2] = {1, 2};
    int e4[2] = {2, 2};
    int *dm2[5] = {e0, e1, e2, e3, e4};
    int cs2[5] = {2, 2, 2, 2, 2};
    CHECK_EQ_INT(numEquivDominoPairs(dm2, 5, cs2), 3);

    int f0[2] = {9, 9};
    int *dm3[1] = {f0};
    int cs3[1] = {2};
    CHECK_EQ_INT(numEquivDominoPairs(dm3, 1, cs3), 0);

    puts("1128. Number of Equivalent Domino Pairs: OK");
    return 0;
}