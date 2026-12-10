#include "test_util.h"

int maxSumAfterPartitioning(int *arr, int arrSize, int k);

int main(void)
{
    int a[7] = {1, 15, 7, 9, 2, 5, 10};
    CHECK_EQ_INT(maxSumAfterPartitioning(a, 7, 3), 84);
    int b[11] = {1, 4, 1, 5, 7, 3, 6, 1, 9, 9, 3};
    CHECK_EQ_INT(maxSumAfterPartitioning(b, 11, 4), 83);
    int c[1] = {1};
    CHECK_EQ_INT(maxSumAfterPartitioning(c, 1, 1), 1);
    int d[5] = {5, 5, 5, 5, 5};
    CHECK_EQ_INT(maxSumAfterPartitioning(d, 5, 2), 25);
    puts("1043. Partition Array for Maximum Sum: OK");
    return 0;
}