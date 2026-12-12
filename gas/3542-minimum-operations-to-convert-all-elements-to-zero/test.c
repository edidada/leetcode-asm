#include "test_util.h"

int minimumOperations(int *nums, int numsSize);

int main(void)
{
    int a[] = {0, 2};
    int b[] = {3, 1, 2, 1};
    int c[] = {1, 2, 1, 2, 1, 2};
    int d[] = {0, 0, 0};

    CHECK_EQ_INT(minimumOperations(a, 2), 1);
    CHECK_EQ_INT(minimumOperations(b, 4), 3);
    CHECK_EQ_INT(minimumOperations(c, 6), 4);
    CHECK_EQ_INT(minimumOperations(d, 3), 0);

    puts("3542. Minimum Operations to Convert All Elements to Zero: OK");
    return 0;
}
