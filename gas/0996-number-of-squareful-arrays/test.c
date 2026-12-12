#include "test_util.h"

int numSquarefulPerms(int *nums, int numsSize);

int main(void)
{
    int a[3] = {1, 17, 8};
    CHECK_EQ_INT(numSquarefulPerms(a, 3), 2);
    int b[2] = {2, 2, };
    CHECK_EQ_INT(numSquarefulPerms(b, 2), 1);
    int c[1] = {1};
    CHECK_EQ_INT(numSquarefulPerms(c, 1), 1);
    int d[4] = {2, 2, 2, 2};
    CHECK_EQ_INT(numSquarefulPerms(d, 4), 1);
    int e[5] = {1, 1, 1, 1, 1};
    CHECK_EQ_INT(numSquarefulPerms(e, 5), 0);
    puts("996. Number of Squareful Arrays: OK");
    return 0;
}