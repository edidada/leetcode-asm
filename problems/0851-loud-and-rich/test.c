#include <stdbool.h>
#include "test_util.h"

int *loudAndRich(int **richer, int richerSize, int *richerColSize,
                 int *quiet, int quietSize, int *returnSize);

int main(void)
{
    int r0[2] = {1,0}, r1[2] = {2,1}, r2[2] = {3,1}, r3[2] = {3,7};
    int r4[2] = {4,3}, r5[2] = {5,3};
    int *ric[6] = {r0, r1, r2, r3, r4, r5};
    int cs[1] = {2};
    int q[8] = {3,2,5,4,6,1,7,0};
    int n = 0;
    int *res = loudAndRich(ric, 6, cs, q, 8, &n);
    CHECK_EQ_INT(n, 8);
    int exp[8] = {5,5,2,5,4,5,6,7};
    for (int i = 0; i < 8; i++) CHECK_EQ_INT(res[i], exp[i]);
    puts("851. Loud and Rich: OK");
    return 0;
}